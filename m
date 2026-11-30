Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057012;
	b=qLWXqffxOA7qMD3m4tGY4XSqhD7L7sbfv3d/BGgAf7WiJ5GLIml72esWphNdn067WXHs
	 waRSSZw4kG44/G2+pVs9jEUyhlzZJR8M8q8C1K1UfuL4yw2WPhZ92fdNkdkSKHfi/9lB3
	 S1AwyWFiXed/TS1lllWG/ipDjJpOb/uOzGc17Qyzimt10Q9q12VJqpQQDK+WA55GW3dto
	 Kgxhkx8yVU3LuSxWZi8LxoiZru8eNQ2qm6UlzAxNfV4MZflzkWvFkOlQoTUuKb1khPYJn
	 lSfJV8RMpbr0+1R2zdJs3Yiq5K8C+LyTErumactJtv7421OXpJlGUSvceH9cll/CQ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057012;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TK7/0AKMv+OJOumlM5cxc/hZR0MuLVgxa/VQzfysvBg=;
	b=gc/UDBHT4kaU8sE7twZyTqnaMUYBXwwgBXuTHrRHBpleR07TGCtrBpxQjsSGQ5okN5xV
	 SnWap4bPuz9K4ufgUz1EQGpNe1QSisxeCkZNPMO+Z88yvgV1qG0ppxvA8LTOQVGqVjgEe
	 BWgIMMFJMNvgZstSYHZTFas+xILuRYgN0MNo+URrwAZx+CG7SSoAuMUTlEjrF27xq6uaP
	 S6DI81QDtk119vCiLeFN8UsEyvzOX2cTR5MVhL4fQuprWvcE3La/wnyAj3z+f9cpMA1vK
	 ZcNenD2qqlF7jtYryF9UOtAWS06GNtDkjW93om+nNhqbeuBcoZmgS29F5vfzIgcogdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cixj/HHs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B31B606A329;
	Mon, 30 Nov 2026 16:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cixj/HHs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBDD51F00925;
	Mon, 30 Nov 2026 16:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057011;
	bh=TK7/0AKMv+OJOumlM5cxc/hZR0MuLVgxa/VQzfysvBg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cixj/HHsBnRdWL44ROjXXMiZZg4s1Ar8rPcvVzz5AUzvEwk0AaTPQBIVi9lTghGYT
	 0I2OdX3pNLd/fle+h9JfAYCQD4hQOYwIVR9hwn0LecDFneIqMbiYrDt3R4laXSO7i4
	 17jIC8rI+5ahMv8LgZgj/c4IvyY7yg45B3P940S5WN8KkRr6nUsqviUQS1Afmwjt2D
	 ZEGikCWpZy6skf+OWga6sz1N4UOAVjuOtXj81RSDAXEgU87ThC4z5vuBd3uh6vRLdx
	 Z8A+F8iuu42PqCPFPiqoV8pKkMpnPfDhWoKuxzQplGLroKtAaALqAka3OajBDMsqXX
	 lA1y2t5wH/3Rg==
From: Mark Brown <broonie@kernel.org>
Date: Mon, 30 Nov 2026 16:35:48 +0000
Subject: [PATCH v22 07/16] KVM: arm64: Forward GCS exceptions to nested
 guests
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-arm64-gcs-v22-7-80454edf47ea@kernel.org>
References: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
In-Reply-To: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Marc Zyngier <maz@kernel.org>, 
 Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Shuah Khan <shuah@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Leonardo Bras <leo.bras@arm.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
 Yao Yuan <yaoyuan@linux.alibaba.com>, linux-arm-kernel@lists.infradead.org, 
 linux-doc@vger.kernel.org, kvmarm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1386; i=broonie@kernel.org;
 h=from:subject:message-id; bh=kGJh3PnAcY54QkkflUim1sffnscxvfFHBN4ngZ3xrM8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5l7f/f7lqlmj2k2XKMrfm2GlO8pf/IDBHKHhzbMehQ
 uujCS1zOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjARs1uMDHt1cs7lveT073j8
 UmqFisbxOzm5v7YUKW9fN6tt4Wb5FE6GPxwBE4o0JPZtm7H6zOOoxXMe/rl8vCfJTOWExKcHRZm
 zfzMDAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

For nested guests where HFGITR_EL2.nGCSSTR_EL1 is clear or when there are
L2 GCS data check exceptions we need to forward the exception to the guest.
Add handling to do so.

Reviewed-by: Leonardo Bras <leo.bras@arm.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Mark Brown <broonie@kernel.org>
---
 arch/arm64/kvm/handle_exit.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index 9931192735d4..acd97a435910 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -304,12 +304,24 @@ static int handle_svc(struct kvm_vcpu *vcpu)
 	return 1;
 }
 
+/*
+ * We might get GCS exceptions that need to be forwarded to the
+ * hypervisor when a nested guest has HFGITR_EL2.nGCSSTR_EL1 clear, or
+ * for a GCS data check exception for a L2 guest.
+ */
 static int kvm_handle_gcs(struct kvm_vcpu *vcpu)
 {
-	/* We don't expect GCS, so treat it with contempt */
-	if (kvm_has_feat(vcpu->kvm, ID_AA64PFR1_EL1, GCS, IMP))
-		WARN_ON_ONCE(1);
+	if (!kvm_has_gcs(vcpu->kvm)) {
+		kvm_inject_undefined(vcpu);
+		return 1;
+	}
 
+	if (vcpu_has_nv(vcpu)) {
+		kvm_inject_nested_sync(vcpu, kvm_vcpu_get_esr(vcpu));
+		return 1;
+	}
+
+	WARN_ON_ONCE(1);
 	kvm_inject_undefined(vcpu);
 	return 1;
 }

-- 
2.47.3

