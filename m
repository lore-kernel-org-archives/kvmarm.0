Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605700;
	b=r+zbwHERBrQCSXQLGSr2cwL69dywIXT+yOaTq98eA/8NyET2pvpgGFYkf15sC1Kaep1l
	 4XWXBLMrFCe2SFvqVx7cJQviqa//oWHy6tDlagEtxCaHGjbR7IxpbQUS5gT6qdRPSkdXM
	 0HNg1dZpy7YFL7TvgYfHnRC+XtpBxF75DUd3UqNOFRws54LMzHevMIBO/lWih4wwO2ofD
	 t6LIU1h5k253zF/QOl0zoCSKwflcItCF6SKs1Db5wqzkhpMUw6vR9gOnVTpw+Zld53IbN
	 FSxut7Bb8zVMGF9b1d2kJvgaNGZsC+H6oXuDlcs9pCxNg2LWuOqTCqce93zfc9bTH2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605700;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=AcoHuYSX2T73aLnrjvwrQIzIuKVY9Jy8mFuexvyTDDo=;
	b=hkSbK6g6Tmy974u9HzHStJmInqo4f5mijakSCGWrHhWqSUc3L1DMqJkWO+QxzBoDhG3x
	 7mRU4emWahWRl1v7B3f+hR7ry9rC7tpX+GsIemC96eK70z3JiawWLeI6MIPhfvo71B/wT
	 0Ap/fBkHcyHId6htZbxeHcLeW/KsZEqabe8dnlTV75qfwg1WMy7DY9oAOYGga8xAL8SHF
	 8bKAgVgzu0IOVHPv5GSnj4/bSiqOUB5lqYcan6+ucEN+Rh3ZkA9wVC6PTGXd93cVg3gOC
	 RUk9nLw9e1Nxz9toQDFxBuo9sqcVXBmmYBGpK6iIiKoboDnkAdYxVH1vwVsYGJ5MttA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qxcse6Hl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B8A606A32E;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qxcse6Hl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB94D1F000E4;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605700;
	bh=AcoHuYSX2T73aLnrjvwrQIzIuKVY9Jy8mFuexvyTDDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qxcse6HlLXAQBIHxt/WeAN30Mzaz9dx3j+ZBTlLrY5r7lzd/GB31JTr87ATHiianx
	 C5MVrhwDuZ0/K3j5/YUXtkPGK4PF5R0MSjP1MlZPj+d14LNQR+rPK3VQBRTkJJ91dC
	 D/JgLnCikJBBIkVUV41sueUEJMexkpsqGLIm3USF0WO2EuIrphD7hQVS3jVCpv306p
	 027DhO+RxwzLC0zJSrY5rF/MW7pOxwOVgfbMsWJ7SK16koJCZyPVHISyqCCV4TqhUf
	 n2RW6hv94QsPU4WHHQ7Bx9l41QvRuKr4/KM+4gUz8X0ZpPZ6/bG0BXyaX3wdAnxXMT
	 mOPW/2kc/yPcA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xeZMI-0000000DBAg-2GxF;
	Fri, 18 Dec 2026 14:54:58 +0000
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
Subject: [PATCH 3/8] KVM: arm64: vgic-v4: Drop custom tracking of residency
Date: Fri, 18 Dec 2026 14:54:49 +0000
Message-ID: <20261218145455.3631025-4-maz@kernel.org>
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

Now that we can reliably rely on the global WFI handling to only
call into the vgic backend code when strictly required, drop the
custom tracking of residency, as it has become pretty useless.

Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-v4.c      |  4 ++--
 drivers/irqchip/irq-gic-v4.c       | 15 ++-------------
 include/linux/irqchip/arm-gic-v4.h |  2 --
 3 files changed, 4 insertions(+), 17 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
index a2672af98885f..272b0f599d43c 100644
--- a/arch/arm64/kvm/vgic/vgic-v4.c
+++ b/arch/arm64/kvm/vgic/vgic-v4.c
@@ -362,7 +362,7 @@ int vgic_v4_put(struct kvm_vcpu *vcpu)
 {
 	struct its_vpe *vpe = &vcpu->arch.vgic_cpu.vgic_v3.its_vpe;
 
-	if (!vgic_supports_direct_irqs(vcpu->kvm) || !vpe->resident)
+	if (!vgic_supports_direct_irqs(vcpu->kvm))
 		return 0;
 
 	return its_make_vpe_non_resident(vpe, vgic_v4_want_doorbell(vcpu));
@@ -373,7 +373,7 @@ int vgic_v4_load(struct kvm_vcpu *vcpu)
 	struct its_vpe *vpe = &vcpu->arch.vgic_cpu.vgic_v3.its_vpe;
 	int err;
 
-	if (!vgic_supports_direct_irqs(vcpu->kvm) || vpe->resident)
+	if (!vgic_supports_direct_irqs(vcpu->kvm))
 		return 0;
 
 	/*
diff --git a/drivers/irqchip/irq-gic-v4.c b/drivers/irqchip/irq-gic-v4.c
index 019aa0ded1bf9..72dd8e7d8cc67 100644
--- a/drivers/irqchip/irq-gic-v4.c
+++ b/drivers/irqchip/irq-gic-v4.c
@@ -262,7 +262,6 @@ int its_make_vpe_non_resident(struct its_vpe *vpe, bool db)
 {
 	struct irq_desc *desc = irq_to_desc(vpe->irq);
 	struct its_cmd_info info = { };
-	int ret;
 
 	WARN_ON(preemptible());
 
@@ -276,19 +275,13 @@ int its_make_vpe_non_resident(struct its_vpe *vpe, bool db)
 			enable_irq(vpe->irq);
 	}
 
-	ret = its_send_vpe_cmd(vpe, &info);
-	if (!ret)
-		vpe->resident = false;
-
 	vpe->ready = false;
-
-	return ret;
+	return its_send_vpe_cmd(vpe, &info);
 }
 
 int its_make_vpe_resident(struct its_vpe *vpe, bool g0en, bool g1en)
 {
 	struct its_cmd_info info = { };
-	int ret;
 
 	WARN_ON(preemptible());
 
@@ -301,11 +294,7 @@ int its_make_vpe_resident(struct its_vpe *vpe, bool g0en, bool g1en)
 		disable_irq_nosync(vpe->irq);
 	}
 
-	ret = its_send_vpe_cmd(vpe, &info);
-	if (!ret)
-		vpe->resident = true;
-
-	return ret;
+	return its_send_vpe_cmd(vpe, &info);
 }
 
 int its_commit_vpe(struct its_vpe *vpe)
diff --git a/include/linux/irqchip/arm-gic-v4.h b/include/linux/irqchip/arm-gic-v4.h
index 0b0887099fd7a..96a5a3346dd98 100644
--- a/include/linux/irqchip/arm-gic-v4.h
+++ b/include/linux/irqchip/arm-gic-v4.h
@@ -45,8 +45,6 @@ struct its_vpe {
 	/* Doorbell interrupt */
 	int			irq;
 	irq_hw_number_t		vpe_db_lpi;
-	/* VPE resident */
-	bool			resident;
 	/* VPT parse complete */
 	bool			ready;
 	union {
-- 
2.47.3

