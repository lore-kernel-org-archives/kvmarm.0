Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605701;
	b=X87EUbrwmycCTi4aYMITfNDLANPAdFYjevEPonk30mk3LUZ5XlMcuBKL8N5fpS7NEPNK
	 5ax6CWYXwjn6GAyq7dbDH6dYLFxiONRz3crQFmFueP01iYSTDSiEZoRD1NAKsZ2QxA1fW
	 xKmWDl0BEmZDjMx01uSZEw5yG5yKRfXFk75M/g1YVdxNoTYvJTrxzYTTrFST5pkNWc0xa
	 XswDZnCacf874PFZ9R5Zatr9VAh8uBm+rlgtEz2qSABU9cACX6FZazD16AlWVv0eXYXGT
	 E/68YUa1rECxVX10f8bFjMNGXCAZ36MsTUyJg5MKKmGvn0vXkdv+9yakXTSBl0OoCqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605701;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=0m+kkTGwnCgOCEiAfTX/Ri3yfwa3Fb0mz1lKyhwRrGo=;
	b=hrAQNivTWNkaK+nYnfeC1BiKjYSfesWFOARzNDIsRezVVRBAYI5IAYvEc/t1vCqk0ORV
	 y7FPcuHQQ/8fRB7d6rbIqQ4YeL/XVzwpuPgJASMlrRa4JX2xbhWXXOYGrAypoczML9Ao7
	 vwTx2xo8rtIHrS3fiDdfEQ/4Mp9aXg+JlRvOdXLdkcNxcOLsaKrOOgJ/FHKT7piTcxdtl
	 Q65hAldvzLSOTVWPA74LktZ1dcYGHL00jVpttP1yqyXOMJxYFTOyMGNu9xI1yiYhaEz8j
	 6uhujEmhYuUGt53YjOQYuDJxJoLbQXQCXNfWpFYDArBwn8SbJQNLuwgOQEh8hjh4oVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Myhb1/GJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B2D606A685;
	Fri, 18 Dec 2026 14:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Myhb1/GJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C3D91F000DE;
	Fri, 18 Dec 2026 14:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605701;
	bh=0m+kkTGwnCgOCEiAfTX/Ri3yfwa3Fb0mz1lKyhwRrGo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Myhb1/GJ9O/KszzrH/tJJGgrTn7sHCrn8gnh0hX12ljjQ0GRpfogYl+XaQTvblJz8
	 nVri/1xC+219LBxfG5yrUFRxrCHIONhyaiHgiDrRAHFE4HE9VMc/gLEFxAtW6Kg49t
	 qY0sOa1HlDGjnUpNgNwTRAxuzDbIXJ4qN2ZzsgBvEUmQVsAOU1XgpkTko6xnObM8so
	 g9YL+/Cw6FXDEXNGHw/ukyptFuVJpVQ4z/Tcmwxt+e5VU6bqtZUed8genl/6F3cY+V
	 nRhAgo11AubvVPSZKy55aER9L6XfFh8fABoG2+CGenmLYZiUuD72AR+v9Jp9ARM/HS
	 QeArhfyD/Iddg==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xeZMJ-0000000DBAg-1ggA;
	Fri, 18 Dec 2026 14:54:59 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Jia He <justin.he@arm.com>
Subject: [PATCH 7/8] KVM: arm64: vgic-v5: Unblock WFI when enabling the IRS
Date: Fri, 18 Dec 2026 14:54:53 +0000
Message-ID: <20261218145455.3631025-8-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218145455.3631025-1-maz@kernel.org>
References: <20261218145455.3631025-1-maz@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, sascha.bischoff@arm.com, justin.he@arm.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

From: Sascha Bischoff <sascha.bischoff@arm.com>

A vCPU entering WFI while the IRS is disabled does not request a
doorbell. If another vCPU enables the IRS, the reload request wakes
the thread, but the halt loop does not treat that request as a reason
to leave WFI. It can put the vCPU back to sleep without making its vPE
resident, so subsequent interrupts cannot wake it.

Use the __vgic_reload() primitive to force a reload on all vCPUs, kicking
them out of WFI is they were there the first place.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-irs-v5.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index c3ad009db85b2..ee9e82d555073 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -184,9 +184,8 @@ static void vgic_v5_mmio_write_irs_misc(struct kvm_vcpu *vcpu, gpa_t addr,
 
 			WRITE_ONCE(vgic->enabled, !!(val & GICV5_IRS_CR0_IRSEN));
 
-			/* Reload other vCPUs on an edge */
 			if (was_enabled != !!(val & GICV5_IRS_CR0_IRSEN))
-				kvm_make_all_cpus_request(vcpu->kvm, KVM_REQ_RELOAD_GIC);
+				__vgic_reload(vcpu->kvm);
 		}
 		return;
 	case GICV5_IRS_CR1:
-- 
2.47.3

