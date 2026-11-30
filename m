Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056998;
	b=IGR7rg/hg7Yav+k14+8qAgae/qyVh1jusIMAfVzT7KjMeQNVUi29CJrXcusXp2QOSFr9
	 4QG+VBE9DRB8H6RDKYDExF5H5EcFRmfdcA+Ph6LWLgUQlc5+vpK+qlaiTatIPClwx8x2s
	 H2nEkP1Qm7v5j35QS0KjMohHwoqE3502A1xrwnfjHdkBy6wc+/dezQSSj9InDa6LoyZ3/
	 3Rjg5OdhP9vjgZMzwUJMsSohQr2i7qTK88xdVGV/zBBtPV3nXadFdhM7o9sg72BBLn4sk
	 bpczgtSReOCWpylRFo1+o7Q1K6bGQFPGb3zEPHdkFFEKjxAXd8w14N4VYkNfGcZ/PBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056998;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KXzLLcSqTdMfprzzs1srJCVXrRwN1qBPSxzvH1QsW7o=;
	b=B9+wJkV+rXvUdLD4ZouFqH5ZQYsJ+f37Uakf+ZXw83v4jOwLLw6TZBPvpc99thCFj+m9
	 wZd9NkoUsAGQhSX/NDMFd4hMghdi5Pwq73pTdvAR8znPGBB/Ua7IfbyBSYkjydgKITD7x
	 2kdlulPLQlbRdIivoW9hjaTvK9AD/Ym8LrD5/M4HA0/xg2Y7ZIrrkPTl2NXhDAMIdBN47
	 1MXX72DHt0gj3WF2bIDDL191gvTLrbFwfLWLVaUAwx57Kvug2xOLOpCgts0rfF5ZhjPcD
	 nnCbea2TZmGymw2PVtGYc07+k1ke/GZEuvK7G0acqI9aQFKif+SASD/Br0pIOzn+7VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDV6FhDS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8DC606A31C;
	Mon, 30 Nov 2026 16:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDV6FhDS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 464251F00927;
	Mon, 30 Nov 2026 16:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056998;
	bh=KXzLLcSqTdMfprzzs1srJCVXrRwN1qBPSxzvH1QsW7o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MDV6FhDS9X/8pmlbE2n1GHix+eNN9TqKlrnU2nC8e3E1sDbli8GO75o2kSve7CPhi
	 xuTcgIS/U2lsZaXGSm6UmvNujroLW6ONsEXOsr6RKMMdpGCAjlRBxTTDnkKCom5W8O
	 KH3fG0Z3qvndwtim4i7E6+KgO03TeGBIu092w2Zs6yPoaOcWpcECIwlQbkrNw9Uhzd
	 heK/6fBdxWvGAWVl9Uuw4MLWgE0zjIS8U0Nz3+FdvXsfHv7tqQxtX9uMIdJQKcTNmr
	 YCEzDVswON6cj1jseyhzJ9D7kq0aZEOoy4dSjwNLziAVyQTsKd6p5/l+T+9Q0eWRzi
	 UZabBWNsHqRfA==
From: Mark Brown <broonie@kernel.org>
Date: Mon, 30 Nov 2026 16:35:45 +0000
Subject: [PATCH v22 04/16] KVM: arm64: Ensure GCS memory effects are
 visible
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
Message-Id: <20261130-arm64-gcs-v22-4-80454edf47ea@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2451; i=broonie@kernel.org;
 h=from:subject:message-id; bh=qjNwgiA2CIv8zDLdTWpmgXi8vH1ed1QQSxKeVaIVHoQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5l7fHLU7+ENj3/Ojmn24djF1mp//WnJ88I/vppv2XH
 M32Hvo8qaOUhUGMi0FWTJElLov7ZX3J6zV8Bxe2wcxhZQIZwsDFKQAT+fSN4b//FfmZF8MzF937
 aqN1vcPv1Azl8suTcieePXrgRkfv0rpwRoYbZxLfVGqGKwnxvo9RPvEnqtri3aIjXLcZmbrKj5f
 0dzIBAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

In order to allow efficient implementation of GCS implementations are
permitted to do GCS specific caching, with barriers implicit in stack
switch operations and GCSB DSYNC as an explicit barrier.  Since we do
not use GCS in the hypervisor or host kernel the hypervisor cannot rely
on any barriers being present in vCPU context switches other than those
it explicitly inserts.  Add explicit barriers when saving vCPU state,
unless we're doing it due to a nested EL transition in which case there
is no need since the guest will not change.

Reviewed-by: Yuan Yao <yaoyuan@linux.alibaba.com>
Reviewed-by: Leonardo Bras <leo.bras@arm.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Mark Brown <broonie@kernel.org>
---
 arch/arm64/kvm/arm.c               | 18 ++++++++++++++++++
 arch/arm64/kvm/hyp/nvhe/hyp-main.c |  7 +++++++
 2 files changed, 25 insertions(+)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index a148e80d0aef..2064cff8e92a 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -826,6 +826,16 @@ static void vhe_vcpu_put(struct kvm_vcpu *vcpu)
 	if (vcpu_has_nv(vcpu))
 		kvm_vcpu_put_hw_mmu(vcpu);
 
+	/*
+	 * Ensure any GCS memory effects from the outgoing vCPU are
+	 * visible elsewhere, nested guests transitioning ELs do not
+	 * need this.
+	 */
+	if (kvm_has_gcs(vcpu->kvm) &&
+	    !vcpu_get_flag(vcpu, IN_NESTED_ERET) &&
+	    !vcpu_get_flag(vcpu, IN_NESTED_EXCEPTION))
+		gcsb_dsync();
+
 	vcpu_put_mmu(vcpu);
 }
 
@@ -836,6 +846,14 @@ static void nvhe_vcpu_put(struct kvm_vcpu *vcpu)
 	kvm_timer_vcpu_put(vcpu);
 	kvm_vgic_put(vcpu);
 	kvm_vcpu_pmu_restore_host(vcpu);
+
+	/*
+	 * Ensure any GCS memory effects from the outgoing vCPU are
+	 * visible elsewhere.
+	 */
+	if (kvm_has_gcs(vcpu->kvm))
+		gcsb_dsync();
+
 	vcpu_put_mmu(vcpu);
 }
 
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 0c023ee0cf42..18030dd0dc0a 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -871,6 +871,13 @@ DEFINE_KVM_HOST_HCALL0(void, __pkvm_vcpu_put)
 			sync_hyp_vcpu_state(hyp_vcpu);
 		}
 
+		/*
+		 * Ensure any GCS memory effects from the outgoing vCPU are
+		 * visible elsewhere even if the host skips syncing.
+		 */
+		if (kvm_has_gcs(hyp_vcpu->vcpu.kvm))
+			gcsb_dsync();
+
 		pkvm_put_hyp_vcpu(hyp_vcpu);
 	}
 }

-- 
2.47.3

