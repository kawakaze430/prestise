package provider

import (
	"context"
	"crypto"
	"crypto/rand"
	"crypto/rsa"
	"crypto/sha256"
	"encoding/base64"
	"testing"
	"time"

	"github.com/coreos/go-oidc/v3/oidc"
	"github.com/golang-jwt/jwt/v5"
	"github.com/stretchr/testify/require"
)

func TestParseIDToken(t *testing.T) {
	key, err := rsa.GenerateKey(rand.Reader, 2048)
	require.NoError(t, err)

	previousVerifiers := OverrideVerifiers
	t.Cleanup(func() { OverrideVerifiers = previousVerifiers })
	OverrideVerifiers = make(map[string]func(context.Context, *oidc.Config) *oidc.IDTokenVerifier)

	const email = "oidc-fixture@example.com"
	const accessToken = "synthetic-oidc-test-access-token"
	accessHash := sha256.Sum256([]byte(accessToken))
	now := time.Unix(1700000000, 0)
	ctx := context.Background()
	for _, fixture := range []struct {
		issuer string
		claims jwt.MapClaims
	}{
		{IssuerGoogle, jwt.MapClaims{
			"email": email, "email_verified": true,
			"at_hash": base64.RawURLEncoding.EncodeToString(accessHash[:16]),
		}},
		{IssuerAzureMicrosoft, jwt.MapClaims{"email": email, "xms_edov": true}},
		{IssuerVercelMarketplace, jwt.MapClaims{"user_email": email}},
	} {
		t.Run(fixture.issuer, func(t *testing.T) {
			config := oidc.ProviderConfig{
				IssuerURL: fixture.issuer,
				AuthURL:   fixture.issuer + "/authorize",
			}
			provider := config.NewProvider(ctx)
			OverrideVerifiers[config.AuthURL] = func(_ context.Context, config *oidc.Config) *oidc.IDTokenVerifier {
				return oidc.NewVerifier(fixture.issuer, &oidc.StaticKeySet{
					PublicKeys: []crypto.PublicKey{&key.PublicKey},
				}, config)
			}

			fixture.claims["iss"] = fixture.issuer
			fixture.claims["sub"] = "oidc-fixture-user"
			fixture.claims["aud"] = "oidc-fixture-client"
			fixture.claims["iat"] = now.Unix()
			fixture.claims["exp"] = now.Add(time.Hour).Unix()
			idToken, err := jwt.NewWithClaims(jwt.SigningMethodRS256, fixture.claims).SignedString(key)
			require.NoError(t, err)

			_, user, err := ParseIDToken(ctx, provider, &oidc.Config{
				ClientID: "oidc-fixture-client",
				Now:      func() time.Time { return now },
			}, idToken, ParseIDTokenOptions{AccessToken: accessToken})
			require.NoError(t, err)
			require.Len(t, user.Emails, 1)
			require.Equal(t, email, user.Emails[0].Email)
			require.True(t, user.Emails[0].Verified)
		})
	}
}

func TestAzureIDTokenClaimsIsEmailVerified(t *testing.T) {
	positiveExamples := []AzureIDTokenClaims{
		{
			Email:                              "test@example.com",
			XMicrosoftEmailDomainOwnerVerified: nil,
		},
		{
			Email:                              "test@example.com",
			XMicrosoftEmailDomainOwnerVerified: true,
		},
		{
			Email:                              "test@example.com",
			XMicrosoftEmailDomainOwnerVerified: "1",
		},
		{
			Email:                              "test@example.com",
			XMicrosoftEmailDomainOwnerVerified: "true",
		},
	}

	negativeExamples := []AzureIDTokenClaims{
		{
			Email:                              "",
			XMicrosoftEmailDomainOwnerVerified: true,
		},
		{
			Email:                              "test@example.com",
			XMicrosoftEmailDomainOwnerVerified: false,
		},
		{
			Email:                              "test@example.com",
			XMicrosoftEmailDomainOwnerVerified: "0",
		},
		{
			Email:                              "test@example.com",
			XMicrosoftEmailDomainOwnerVerified: "false",
		},
		{
			Email:                              "test@example.com",
			XMicrosoftEmailDomainOwnerVerified: float32(0),
		},
		{
			Email:                              "test@example.com",
			XMicrosoftEmailDomainOwnerVerified: float64(0),
		},
		{
			Email:                              "test@example.com",
			XMicrosoftEmailDomainOwnerVerified: int(0),
		},
		{
			Email:                              "test@example.com",
			XMicrosoftEmailDomainOwnerVerified: int32(0),
		},
		{
			Email:                              "test@example.com",
			XMicrosoftEmailDomainOwnerVerified: int64(0),
		},
	}

	for i, example := range positiveExamples {
		if !example.IsEmailVerified() {
			t.Errorf("positive example %v reports negative result", i)
		}
	}

	for i, example := range negativeExamples {
		if example.IsEmailVerified() {
			t.Errorf("negative example %v reports positive result", i)
		}
	}
}
