Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548891;
	b=WKw0BSyDwgBkqcdQjlmG0MyTligUXRTSCFk/KK2GQA2A2Lw9+5bnhYR5a3KXk/upjUA/
	 fgsxYNFNOg2Iq+duWnSLJ1RLXXXRPRrRi1AqDXH9Gh9hlzu2LcgaIHmagy67ce9IKgKRn
	 yqIK0jMTyPdNp++m9zVv3KnUk07zMhyfBI5RxltH7BRtWLvulvtebyaJZ4VmXsco0cPTl
	 lUIakh12FSGUj3gS8k2lKhJIQQqnbQoEp8VNrOBFw7Q0j1Wl4LHqzvrG7JUxedbeyhpKy
	 fIOnZe5pQosRuJYkVM4ts15v+PBuUyh5kENQkX5jwD4gZmiHr9bVB0LmBFZ3YgWgM6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dm08kz+Wewyx7IfsW6xoYFP1Px7ZyKcfBWHSvC6WWwc=;
	b=ymgDS4PZxmR8wexE+9x4VbO8ZhdDKT7eJXO89A9kVIC87cTzJglr9Ct8Ogz02tn8g8Z2
	 toKb1qRKErOjrGx0E/flkNZWuH8P8EUVEcsGIRRRmG2/k4sNfBXCLqAawf9ukNVmQFxiK
	 wgl+KcZmdDAWohQcOgdMK2yiMR+ClJFZi0hQ6TiclNx0EvPLkOi4DoC4AVRZ2eSla6kou
	 3k269jX0emOG8MrLw0cKWRqstYTDycsEHiLMFYUP/aa3WSujK3paLoq0QQQmbby+SlRpx
	 cD3qrJTZRmQ4Q8VzHc195px0YnSMgn/foOkTdtbkLGpZpOeV2S8q2haaSGLmFXw/qkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gUhiQo0s;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211C9606A682
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 12:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211C9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gUhiQo0s
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c55f07466aaso639897766b.1
        for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 04:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798548888; x=1799153688; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dm08kz+Wewyx7IfsW6xoYFP1Px7ZyKcfBWHSvC6WWwc=;
        b=gUhiQo0s9dCQRFG5AZFkNQBXC2KtG6abOqf3S5IGKn3NukfZbJXC+9YnjO09vjaLr1
         7XTSoftq4x+hiXHQ8fZTQz4KiiwnMRHHBbwLJA4ceTYQvJyIAGTKR0FdX7L2Ip2VNe5+
         scA6UsRkOu25jhGTPBKIYDhu7aZrFwfOtVsINuFxSy621S0VsKUDJ4L6R7w1w1PSYuh7
         PxnHzg16wUJNkdTzv4H8QelN1N4E7W/F4o4Rs7cAayvJMVpldSRNXp+ppKqyPc3Bd7lv
         +J2MtYNzXZN6UHDVFAiTDeCRh8I7TrDdJG14+KYV1r+mgOZvVTxuVl4hF4OtDKoWUFnf
         xLGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548888; x=1799153688;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dm08kz+Wewyx7IfsW6xoYFP1Px7ZyKcfBWHSvC6WWwc=;
        b=ZGBOLMDJtS4Ab7/+J+rZf4HE8ITkou07WtulnyIQB10epG7XFwFTfB7eAM+q/Mup8E
         h4RhCt55CXswBobzkWsUvkPy95vzswNMrydrd5kyHRERpPp/XNRi6n9B+VG8s65DpVXc
         5DKLm6XNRoY/HZwk7bnK5TNrExYmUClZeYiKhm3nkv5MZ+2h1t1335Va/ddZq0E3WEso
         1XiwHSHYJUmRLwKBbmSta6X/ZPuuqoVQzRX+t1bfjtvfFXww5eGN3TqGAQOg/Pgpy65p
         6eh28QhaVJE+A6oekz2a8qWTBvYtxKqUjNDNeUfMeaLtApLhF1ZLgmJ/ehZVoRdSJs3f
         jcww==
X-Forwarded-Encrypted: i=1; AL+hErG1JaIinomeGJZjPMcidxqtunUsBRzns48FSabpNK9MRRRT9WxvvpFg2ixcHual0PHcj5hIlug=@lists.linux.dev
X-Gm-Message-State: AB4q+uFwEOtaezuukdcBdLscEJNoPA3+C3WYlR19Qsfu403LxWTorK38
	a7+Vn4pB15jY0cTgpS/E7zZO1EXgZxOnNfSw2iVeR/Yt0FmzTsA6tqLD/iJcCDJ+R+bVnsDFo34
	04kQiHij25Eypiw==
X-Received: from edpm26.prod.google.com ([2002:aa7:c2da:0:b0:6cc:b30e:6c55])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1ecf:b0:6d1:acb4:fb98 with SMTP id 4fb4d7f45d1cf-6d2ffabd01dmr12195052a12.14.1798548888165;
 Tue, 29 Dec 2026 04:54:48 -0800 (PST)
Date: Tue, 29 Dec 2026 12:54:16 +0000
In-Reply-To: <20261229125417.3639792-1-smostafa@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261229125417.3639792-1-smostafa@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229125417.3639792-2-smostafa@google.com>
Subject: [PATCH 1/2] KVM: arm64: vgic-v3: Notify irqfds on EOI even if not
 seen active
From: Mostafa Saleh <smostafa@google.com>
To: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Cc: maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev, 
	joey.gouly@arm.com, seiden@linux.ibm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	suzuki.poulose@arm.com, seanjc@google.com, pbonzini@redhat.com, 
	shuah@kernel.org, Mostafa Saleh <smostafa@google.com>, 
	Punit Sharma <punitsharmas@google.com>
Content-Type: text/plain; charset="UTF-8"

When a level-triggered SPI is injected into a VM, the guest can ack and
deactivate it within the same vCPU run. This raises a maintenance
interrupt, which exits the guest. kvm_vgic_sync_hwstate() then calls
vgic_fold_state() and vgic_v3_fold_lr_state(), which inspects each LR
in vgic_v3_fold_lr(). If the guest has handled the interrupt, this
calls kvm_notify_acked_irq() to lower the virtual line and trigger
resampling, so that VFIO unmasks the physical interrupt.

KVM decides whether the interrupt was deactivated with:

  deactivated = irq->active && !(val & ICH_LR_ACTIVE_BIT);

However, the LR state is only copied to irq->active when the LRs are
folded, so KVM misses that the interrupt was briefly active during the
last vCPU run. The notification is then skipped, so the virtual line
stays asserted and KVM injects the same interrupt again after each EOI.
This repeats until an unrelated exit, such as a host timer tick, lands
between the guest's ack and EOI and lets KVM see the interrupt active.
Until then, VFIO keeps the physical interrupt masked, so the next
device interrupt is delayed.

Also treat an interrupt as deactivated if it was in an LR that now
signals an EOI maintenance interrupt. Emulated deactivations, such as a
trapped DIR write, still check irq->active. Add an argument to
vgic_v3_fold_lr() to tell the two apart, as checking irq->on_lr instead
is racy: vgic_v3_deactivate() drops irq->irq_lock before folding, so
another vCPU can load the interrupt into an LR in between and cause a
spurious notification.

Fixes: 1c3b3cadcd69 ("KVM: arm64: GICv3: Add SPI tracking to handle asymmetric deactivation")
Reported-by: Punit Sharma <punitsharmas@google.com>
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 arch/arm64/kvm/vgic/vgic-v3.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v3.c b/arch/arm64/kvm/vgic/vgic-v3.c
index 65b77fb35be3..38cd21171bcb 100644
--- a/arch/arm64/kvm/vgic/vgic-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-v3.c
@@ -71,7 +71,7 @@ static bool lr_signals_eoi_mi(u64 lr_val)
 	       !(lr_val & ICH_LR_HW);
 }
 
-static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val)
+static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val, bool from_lr)
 {
 	struct vgic_irq *irq;
 	bool is_v2_sgi = false;
@@ -93,7 +93,13 @@ static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val)
 		/* Always preserve the active bit for !LPIs, note deactivation */
 		if (irq->intid >= VGIC_MIN_LPI)
 			val &= ~ICH_LR_ACTIVE_BIT;
-		deactivated = irq->active && !(val & ICH_LR_ACTIVE_BIT);
+
+		/*
+		 * The guest can ack and deactivate an IRQ between two folds, so
+		 * one that was in an LR may never have been seen active.
+		 */
+		deactivated = (irq->active && !(val & ICH_LR_ACTIVE_BIT)) ||
+			      (from_lr && lr_signals_eoi_mi(val));
 		irq->active = !!(val & ICH_LR_ACTIVE_BIT);
 
 		/* Edge is the only case where we preserve the pending bit */
@@ -153,7 +159,7 @@ void vgic_v3_fold_lr_state(struct kvm_vcpu *vcpu)
 	DEBUG_SPINLOCK_BUG_ON(!irqs_disabled());
 
 	for (int lr = 0; lr < cpuif->used_lrs; lr++)
-		vgic_v3_fold_lr(vcpu, cpuif->vgic_lr[lr]);
+		vgic_v3_fold_lr(vcpu, cpuif->vgic_lr[lr], true);
 
 	cpuif->used_lrs = 0;
 	if (!irq)
@@ -189,7 +195,7 @@ void vgic_v3_fold_lr_state(struct kvm_vcpu *vcpu)
 		if (lr & ICH_LR_HW)
 			vgic_v3_deactivate_phys(FIELD_GET(ICH_LR_PHYS_ID_MASK, lr));
 
-		vgic_v3_fold_lr(vcpu, lr);
+		vgic_v3_fold_lr(vcpu, lr, false);
 		eoicount--;
 	}
 }
@@ -286,7 +292,7 @@ void vgic_v3_deactivate(struct kvm_vcpu *vcpu, u64 val)
 	if ((lr & ICH_LR_HW) && !vgic_state_is_nested(vcpu))
 		vgic_v3_deactivate_phys(FIELD_GET(ICH_LR_PHYS_ID_MASK, lr));
 
-	vgic_v3_fold_lr(vcpu, lr);
+	vgic_v3_fold_lr(vcpu, lr, false);
 
 put:
 	vgic_put_irq(vcpu->kvm, irq);
-- 
2.98.0.rc2.307.g244b56dba8-goog

