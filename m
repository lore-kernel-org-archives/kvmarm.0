Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592894;
	b=I61mipRfNM6eolCMYHKeD0Hs/y7f1QZA/1T/giA/afqO+CQnaBPlxiNyIYCaTUZDXGk2
	 kAjzIbYZOyHrXvemI0WEGQFUB77CxBe+9lD9w7rK726GiD4M5mNgmbVAs0ZEw34LXnAHo
	 zoNQ0EKFJ/SMxPTO9ZHh1q7LAnu1SMCds7+cUZKoYu0jT+khpmqBymc+wIrNsoDn5FnWR
	 s+s/eU6ZrZWK1pAE+JfAvcI+jYv1eEHVOhL+8AKrFxFD3ARlC8x9trsn3XbBc8aMsEhp/
	 pdXPwHcPbvdc/g+CGx744J4d7hfpgIEnk8y9GniYKc32rQ3Qbdv1Ey5FnMhaV4N2Gkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Omdsuo1R5XSyAIraimZ6AdB2lZ8KGNlAqTetF2RD8Pc=;
	b=iBLE3V6e6yUmvlrTWI3I/GppAEPXDQpXCYssaRSSgIjW1qiTyOAfDQfIaqhnZXXyy1j0
	 ZHl809RqPLlmNuQc4b6BVTMYU86M45OneQD9dzpecyuqeHupGFo5S7Ar5z3cyCo5WCsN4
	 x0trJHTEOj4iMSXkVYWBwxWe0X3XVke5oPS7TJw5lqiQ31UliVh6OWMUB3VFEOxBTFvJS
	 5LPg1PdosZMaWliq6nmwvVQw69XfZ2zRV30oAHui/5X3ZJJpApzeyscSY8I6viCYExkzB
	 akwIQ1Q2Xzd6G9uIjkXynNSjA5rHxVCq8rrRj0yEHL5W1EaCBtGDCPyoun4g4iQ3w5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=dw0xBJTE;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F81606A332
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 11:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F81606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=dw0xBJTE
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso544145f8f.2
        for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 03:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592893; x=1798197693; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Omdsuo1R5XSyAIraimZ6AdB2lZ8KGNlAqTetF2RD8Pc=;
        b=dw0xBJTEqN0M+OZJfdJOeBRhQKUFHk+b/fphuhKLLWbV4R5MLW/Z9AsNgQfFkzsJGQ
         AsYtbC6EzixZS/j9QdMBpd3/l3jZArArVeNAcpBXtxsWaMEAYPl7L157M4tvdXktIzZr
         N6Q/aZNKeNNZSGHdu8p7zaUdZvFrCHJCcHvW0RwiX3oP7sbFh8i54R0QmoROmvMNx7iA
         LtNXWmV24Y5owQ8ncayjvQNQcWXOMRORlF0vY0uLdZEP0D8WhAdVuMSaHtMsHKDrXdh/
         RvwpWP827CM0B0joLtE+IqyHJSPp+SLLfMTYOmmOT3ku3E8jVpmyw8KdBN0+rTYBOo+p
         Iyhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592893; x=1798197693;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Omdsuo1R5XSyAIraimZ6AdB2lZ8KGNlAqTetF2RD8Pc=;
        b=sduUGs3liwbdNp/XJdK5EtYl9ZgZJdgM2KE0z01GHVoAqGNYiAcmB9iWbbRvafDR7i
         wjJqWdDFqAxQBSOCrh1F2d9oQl2+DSqWvxsjVWnwqD5JWd0tvKAia5eB3Fc4Ca2xaYvi
         UrnVQ2p6WBkPtvehk8bZKe47v9S6o/i4v13bGa53R9dWCYtV6VOdO/MaQ5WYT8QP0/WJ
         GNB0RSlGoUPsuazesPKtziU+2rcD8foFs5bwMgxEaOxQmpYyRhRrVETLOK0GNsvMhOce
         9QI390x3/2r/D9HO1eTPPsLWAH6nMCBH5WsF43htDpa8FhZhKJztXJyXY7CaYJrAz0zu
         wmvQ==
X-Forwarded-Encrypted: i=1; AL+hErHcAADodJOg74C4S5CzEv8ArxioYpRI1Ew7mna02ACggVaZK/dbWTTm+FSPEsgz0nuUuftiOWw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGsPoiyPDl32c5pcawWlTC5fLyLpbBY2BqJ35iw3+mwZkjUbYcQ
	cbXh3lZYeK3RYTrLmDHixnf5mDrCrrH1tQ7Itn5+L70qCiQb1bKamSp/3ceKPTDF/F4=
X-Gm-Gg: AZFdTZciSDfie8cI1BzyHX2lKhtMpM0CJqFUoGPFHwy8EBg+vbBoiVRHCxI27gGbeh0
	YGdVR9ab0JcHKued8E8ojRJyGNIy5u23ESF+dQGLxVftLwpiXLD/X4JjUeozVHwpBhAzM8V3arq
	1DPJqXJJ/wQ2bUCvCdXsXfEP7BVbCU5ZV4TF5pMr2g4MVqdpHyhJnYgylQN2LExRoEVYS4TF3yF
	6ZdkDzshZlGUqSMcblQSHhh53NehFYG/ooV/k2Isyh5506jrQaPnzTVdXF5ST0c/K0K9w9qe2WS
	7gEDy1MIVtWOWyMC825BBj0Rj8ZhvK1jS/5U5/3oC6wc0+yPkpXHPr8ZBEjaJ+vj8nTZVTkYWU+
	iLC0WDEcU8xBTSff7B8HvjAfQxL1EB25JViz8pM5GVJTU5PqW3e3428rPqMmSIhaLo4JkSYDgvz
	s2hOwfYEQyctdBXtPG2SIReRB9V+6CcBMYcoN5MUrwp16nRdBrayyQVZ1S0hcxUUQe7/7oNm5OQ
	/MsmTnXjhhaIhKPVQfTXmjk9geaG1PrvE1/lrJJVmuuCPwRpWR4GCchDuK+HkKAQTLTOToWXvQs
	F436AD8Zr74H7wXwzr082t23aQpt0dhdO0UnmIpO6w==
X-Received: by 2002:a05:6000:2307:b0:4ed:b3d4:4b4c with SMTP id ffacd0b85a97d-4edb3d44bdbmr1980497f8f.5.1797592892799;
        Fri, 18 Dec 2026 03:21:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm14758960f8f.47.2026.12.18.03.21.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:32 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:04 +0300
Subject: [PATCH 2/5] KVM: arm64: vgic: Don't lower max_vcpus when
 kvm_vgic_create() fails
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
Message-Id: <20261218-vgic-setup-v1-2-b4fac7ab895f@pereq.eu>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
In-Reply-To: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
 Sascha Bischoff <Sascha.Bischoff@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

The kvm_vgic_create() function updates kvm->max_vcpus at the start
of the function but doesn't reset it back to the original value on
any error paths.

I'm going to go out on a limb here and say that I suspect most VMMs
will give up if KVM_CREATE_DEVICE fails instead of continuing to try
use the bogus VM.  Thus, this has very limited impact on real life.
However our internal model is a special kind of stupid and will keep
doing stuff.  ;)

Delay setting the ->max_vcpus until the end of the function.

Fixes: 3caa2d8c3b2d ("arm/arm64: KVM: make the maximum number of vCPUs a per-VM value")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-init.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b742..4af558a20751 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -72,6 +72,7 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 {
 	struct kvm_vcpu *vcpu;
 	unsigned long i;
+	int max_vcpus;
 	int ret;
 
 	/*
@@ -130,15 +131,16 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 		goto out_unlock;
 	ret = 0;
 
+	max_vcpus = kvm->max_vcpus;
 	switch (type) {
 	case KVM_DEV_TYPE_ARM_VGIC_V2:
-		kvm->max_vcpus = VGIC_V2_MAX_CPUS;
+		max_vcpus = VGIC_V2_MAX_CPUS;
 		break;
 	case KVM_DEV_TYPE_ARM_VGIC_V3:
-		kvm->max_vcpus = VGIC_V3_MAX_CPUS;
+		max_vcpus = VGIC_V3_MAX_CPUS;
 		break;
 	case KVM_DEV_TYPE_ARM_VGIC_V5:
-		kvm->max_vcpus = kvm_vgic_global_state.max_gicv5_vcpus;
+		max_vcpus = kvm_vgic_global_state.max_gicv5_vcpus;
 		break;
 	}
 
@@ -149,13 +151,13 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 	 * creates them.
 	 */
 	kvm_for_each_vcpu(i, vcpu, kvm) {
-		if (vcpu->vcpu_id >= kvm->max_vcpus) {
+		if (vcpu->vcpu_id >= max_vcpus) {
 			ret = -E2BIG;
 			goto out_unlock;
 		}
 	}
 
-	if (atomic_read(&kvm->online_vcpus) > kvm->max_vcpus) {
+	if (atomic_read(&kvm->online_vcpus) > max_vcpus) {
 		ret = -E2BIG;
 		goto out_unlock;
 	}
@@ -219,6 +221,7 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 		kvm_timer_init_vm(kvm);
 	}
 
+	kvm->max_vcpus = max_vcpus;
 	goto out_unlock;
 
 out_free_private_irqs:

-- 
2.53.0

