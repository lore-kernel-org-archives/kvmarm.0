Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982614;
	b=3XHLLEOT5SM8uFnH4xYQHb7MxXWykkCenwrcnIZ5putEhXyZzzfbhJqBc9f+Sg3+QUaK
	 Bwdbt1fCyH+07DILHJ/uA8Q3bAUhPcGyESj1nddjZ+yS+iNU19bBGQc8qkbMu9r5IdEi9
	 Wcq/IMW4K5/qkuHd3sK7FeZvW7J1B/1LL7jj2iRzY9XFJK6Ihwv1dIkYhGK2Jbn/XlgYI
	 l2S6LZt0DuHbkaZbf27OeLRehExLUFPLoyNAnUHYZ7og0BF2OBQ4afgHQZcO25EkP1jC9
	 HNgBSLwIX1NkqBGC4txzu11BaHV2s+A5QdNCfC4JdTWHcPHn6QQsvj6HOjMpTQkcGbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982614;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-SA-Exim-Connect-IP:
	 X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=+ru1dUY/97LP9lWYwjpZIqwKJoxXplcy4RkKaqU3XoM=;
	b=ESMTWujz55s1nXFmZepgQ57zZ1BmvPXozB7ft18AKSw53qubJbLaxG+FGno4gdwzBBOW
	 lU5TTsDGdKJRO4F/5zihUyNCtsz3Vb8ezQRaD0O5KCdR4WrIlXKX6b/rtHFG/+ood2e2f
	 G4a9SaR6qicU1j5seGCK83hnLDf5BcglbvjS0XraofdgNno2uHVaW1RBn3/mx8r9JDryr
	 2HWiikwTEV25Iahz7J96YuUmNwsCqW00ddMm9MJ6XdLHKDeq9NPCHv+rcYJrzljQM4MFb
	 dT2CFNDpERbJmCQ7U3NTQ8DbXe4A4XASxFrRORGcj2rVMcGy+phD2tmYH6AlJ92bCRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuWUgQ9e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF28606A696;
	Fri, 11 Dec 2026 09:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuWUgQ9e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D1FB1F0092B;
	Fri, 11 Dec 2026 09:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796982613;
	bh=+ru1dUY/97LP9lWYwjpZIqwKJoxXplcy4RkKaqU3XoM=;
	h=From:To:Cc:Subject:Date;
	b=TuWUgQ9eWr4w6WO4fWZMUYNyjQ1A/aqaMjAVt9Xt5QPsz1J9kEGs6b4Pnd9ZKGRqM
	 JiK/poDcrgkhyMmLFHaKdWPTlr9KxpzKnN13CEePFMTCId80mhp5pOGoxZ5uzpHwQK
	 FQ0xiXcbpZyWgdI5txLAudWDJFHbeB37pxb0uzVxNjSTCTBy+NwBwZ8yG1QQ2ehXN3
	 PAmO7/AeTAsQWn0IVFG1nmyJ7+Bj5hfjzzsEm7FSPuqkk1iFOdtswt86G01+sUQyBT
	 7Un/kYj7qPxV7sH7K24Tc8mn+j9TkbeJmXvzB5hvI5Xwnd4qcmiQDlsjtmwSXoE24C
	 3sZZMDxf74lPg==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xbxGV-0000000A2r9-0vmR;
	Fri, 11 Dec 2026 09:50:11 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	justin.he@arm.com,
	Dan Carpenter <dan@pereq.eu>,
	stable@vger.kernel.org
Subject: [PATCH] KVM: arm64: Revert "KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS"
Date: Fri, 11 Dec 2026 09:50:07 +0000
Message-ID: <20261211095007.2284301-1-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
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
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, justin.he@arm.com, dan@pereq.eu, stable@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

This reverts commit 5651590be08a6dc7e36cbef415c8f23af1cda4d9.

Directly loading the vcpu on event injection opens a can of worm:
Nothing says that the vcpu is in a state where an exception can be
reliably injected, as it may not have been initialised yet, and
the state is essentially unknown.

The correct way to handle that is to ensure that the VM has gone
through an init phase beforehand, which is being handled by
separate changes (as per the link below).

Fixes: 5651590be08a6 ("KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS")
Link: https://lore.kernel.org/r/20261207142851.3709151-2-justin.he@arm.com
Signed-off-by: Marc Zyngier <maz@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/arm.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 997a920ba85fa..5ef62490f66cf 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -2013,7 +2013,7 @@ static int kvm_arm_vcpu_get_events(struct kvm_vcpu *vcpu,
 static int kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 				   struct kvm_vcpu_events *events)
 {
-	int i, ret;
+	int i;
 
 	/* check whether the reserved field is zero */
 	for (i = 0; i < ARRAY_SIZE(events->reserved); i++)
@@ -2025,11 +2025,7 @@ static int kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 		if (events->exception.pad[i])
 			return -EINVAL;
 
-	vcpu_load(vcpu);
-	ret = __kvm_arm_vcpu_set_events(vcpu, events);
-	vcpu_put(vcpu);
-
-	return ret;
+	return __kvm_arm_vcpu_set_events(vcpu, events);
 }
 
 /*
-- 
2.47.3

