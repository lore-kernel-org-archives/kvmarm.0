Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374100;
	b=leob98C9Gv4/XHtj+FIFEr4f5pXsFd6GkvF2rcYA1iGJlRoZBm9aYlc0AKFQSf5EhJnl
	 AV83sdcI5L/NJ9RlWnuXn+jTTwBYr5O+vGcuOLHUtVUc+GdDuZJq+BxahYwOOKECkD3M/
	 IWy9wN3C6Sl+PCU7SdDkdQ2LWJUQI8A31/ZETgnBQe3X66kRArHnghHPTKGvKUmUcPqZ7
	 95CrKlHkhtSMuKsEl/4Hv4SOp2YqwJDv8GIMwhcEhQOCh2r3/cjLUHLwq/msZm2YoMMVE
	 NawRHHvZL6yTEvZ1aQiE4c9NdN0Nla2h4eQagutw8DC3eYbUtoAhk7tsG9Eac7P3frw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JCY/tV6o05Rb0own2l3tXN5yyU3Djl1jO8hdxhupb6A=;
	b=GRbKSFCzghCf8du22yQCmH+dmOp2051J+5iNN7ugajPqHbbVYdJf9qHn9ch+ChXy3J0+
	 qwQbTBfZh1sfttnWmGaybGXMst00hbWWTiPQTMukr50hBaNe2kOwEp0tATXisFcF4QLcq
	 SE7/ihvlEAswJzlkNdiVoyY6rjRz8gA6FobNxnaryJs1+cPCsqSwVgOpgqFjU6oIq1jnA
	 3jk+7NlHEHKCabrfSGpAKj3lxqxSEdTTZbBYC84ADqM86iOH1v8HQ8L4z+aAJFXkW9mWP
	 cS41Zt/vWiqkO3hsuhcjTBfIv03SHFDTh2btZpmcsgEsmP0UXF6DG8pRiR43R3ib8tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="Lfw/TSs6";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7E5606A68E
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 08:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B7E5606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Lfw/TSs6
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a32576da88so366058f8f.3
        for <kvmarm@lists.linux.dev>; Fri, 04 Dec 2026 00:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374098; x=1796978898; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JCY/tV6o05Rb0own2l3tXN5yyU3Djl1jO8hdxhupb6A=;
        b=Lfw/TSs6G4f9yEn1Ejt4cQRzp8sDWQ5UJfEN7OI68UBaNHhEr1BtTAQk2uBLEAYX14
         djb3V6Tjp/2BQ0FxEojc1lvjvelED78pUe8k1av/jCYFOO1wIn7aJmDaSKmQmKaFDmp0
         CWbmBDSJOzYDz2a+5t/4NNKSSYre+NDHMa/SWFkC+KGDHR/G8xQSUQCSp5l8mQnmiySf
         xD4+2uSf0E8Qg/IlIVWzKnvd31tODb6aK6JIDR2DrmbKnCL18AIjDnGUwVabSY85bQee
         4tzG2n9yuSRdogiDiAQWfqxzhkFsis19ry3W2jJ7qj4FpFPFQCNmuqd8zxNoYG8ldoRJ
         xzww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374098; x=1796978898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JCY/tV6o05Rb0own2l3tXN5yyU3Djl1jO8hdxhupb6A=;
        b=jJwYIHflGD8UPmvFF5ur3vUQCmTn7s2LRSfH3zTTAafPstBLlWAwvyuXnKTM0wLHlW
         vkiRjrGUPECeNiJmYqYQTnuTdCn8kFEdnLAipZe5SoA4j82eVPIsyVT3ELff21H/Krk6
         KkWbVtf3rsfWTeMSfIrBW4O4PJ4qMl1k8OaS4GH6l4oRpNiT63kKh5ww8DxZkqiNPKiR
         ieAYQ4wk6mgg0wjVt5sDo/0KK+CXs6OjD8wNvqrZ378NgIJw/8IrKRqJTD3njztp9bux
         PSu0B0+9p0d4MNyCyLmcL7OzIFItjVKX1Us5FdOnCAjHZv52yrNL8SQsGu/W3hBgM6dA
         UGiQ==
X-Forwarded-Encrypted: i=1; AL+hErF+Tq+oeWRq7kF6CvIRR3qklM2mzrqtiAZ8D2mByzSxMerafNuPR9AbE00GLNXcu1XKaLY2R7A=@lists.linux.dev
X-Gm-Message-State: APuU4Z8L4yeDY+HDo70E3xc+DHKCwoFBSEK09dWJTHA0PZ1PkpMopOv/
	7Db00MlWI1a0whlJD6pDXLxuX8VB4sGfnprwNr/3Qi3b5WWR/ecnlt19l5ItjwOj6pQ=
X-Gm-Gg: AZFdTZcDkFku1ALombjTy8DeQi1wu3ab6+sOxHb1lvBHCCVa+5Hau28lwg3Yi4+jXR4
	NEtMpwL9xKwjnVyhDQ/7tH568ykasRwaD0nQglQu94t1h9ANHo2ASUcMY5Pw7eWycf2UAEcozpT
	0daRG1ut0hB8UMNf0P18wLB00cuRRHvEEFLONyBGEatFbH7acTAkmkBzv30v7iqxXqjcIaPpa74
	kJvUBKJ02ODQwqjOZX1YfJXkrZCt0xq7873wVqJXzd1VM+EbFy9G8o9LRa2rt7GzzDdRbnC4znI
	8YLy2GF66jYQGAJ1i0UPIUsoKeyPvL2PeI0QoiYoenpb5in7uqplbnV1iXdLgh0l2G9dxZ2y2ed
	3/DZ45RJLKbI/KCFsmN4Vj822lztIZgO/4zdmq8BEev4HJ5dij00wfYa6HS571uPgL0pcmRAjRI
	kMK3aGROH5wIAgWFFpYAlK/kek5CJcxe7BVHONVHwLiEbyiREIiltNEPPB7QArUFpQNs30dZB9x
	VoZwKm5z09m1cjsBT158eheOtZwlBUINCLM1rqZZMXtW14YdAEXagvrAKg/6uYOA6tk2CFq1cci
	tcS4j5DbzJgApZqz8eo=
X-Received: by 2002:a05:6000:98d:b0:4d0:97a8:e1b1 with SMTP id ffacd0b85a97d-4d1eb4f8be2mr1986780f8f.57.1796374097962;
        Fri, 04 Dec 2026 00:48:17 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c8csm3852742f8f.2.2026.12.04.00.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:17 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:05 +0300
Subject: [PATCH v4 1/9] KVM: arm64: nv: Use a vcpu request to reprogram the
 PMU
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
Message-Id: <20261204-double_exception_v4-v4-1-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

Sashiko pointed out a sleeping in atomic bug in
kvm_pmu_nested_transition().

BUG: sleeping function called from invalid context at ./include/linux/sched/mm.h:322
 kmem_cache_alloc_node_noprof (mm/slub.c:4679)
 perf_event_alloc (kernel/events/core.c:13522)
 perf_event_create_kernel_counter (kernel/events/core.c:14500 kernel/events/core.c:14477)
 kvm_pmu_create_perf_event (arch/arm64/kvm/pmu-emul.c:743 (discriminator 1))
 kvm_pmu_nested_transition (arch/arm64/kvm/pmu-emul.c:1360)
 kvm_inject_nested (arch/arm64/kvm/emulate-nested.c:2932)
 kvm_inject_nested_serror (arch/arm64/kvm/emulate-nested.c:2984)
 kvm_inject_serror_esr (arch/arm64/kvm/inject_fault.c:365)
 kvm_nested_sync_hwstate (arch/arm64/kvm/nested.c:2245 (discriminator 1))
 kvm_arch_vcpu_ioctl_run (arch/arm64/kvm/arm.c:1560)

The problem is that kvm_arch_vcpu_ioctl_run() calls preempt_disable()
and perf_event_alloc() does a sleeping allocation.  Fix this by moving
the transition into a vCPU request.  It is safe to delay the transition
because the request is still handled before the vcpu runs again.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-232776@kernel.org/
Suggested-by: Oliver Upton <oupton@kernel.org>
Fixes: ae323e035801 ("KVM: arm64: nv: Reprogram PMU events affected by nested transition")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: New patch
---
 arch/arm64/include/asm/kvm_host.h | 1 +
 arch/arm64/kvm/arm.c              | 3 +++
 arch/arm64/kvm/emulate-nested.c   | 4 ++--
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 0614c3b3a40d..6a22156c9107 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -62,6 +62,7 @@
 #define KVM_REQ_MAP_L1_VNCR_EL2		KVM_ARCH_REQ(10)
 #define KVM_REQ_VGIC_PROCESS_UPDATE	KVM_ARCH_REQ(11)
 #define KVM_REQ_RELOAD_GICv5		KVM_ARCH_REQ(12)
+#define KVM_REQ_NESTED_PMU_TRANSITION	KVM_ARCH_REQ(13)
 
 /* Bit indices for kvm_arch::flags */
 enum {
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index a148e80d0aef..fe5e4e47b935 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1310,6 +1310,9 @@ static int check_vcpu_requests(struct kvm_vcpu *vcpu)
 			return 0;
 
 		check_nested_vcpu_requests(vcpu);
+
+		if (kvm_check_request(KVM_REQ_NESTED_PMU_TRANSITION, vcpu))
+			kvm_pmu_nested_transition(vcpu);
 	}
 
 	return 1;
diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nested.c
index 39136a89d74b..ee71dfc4b861 100644
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -2837,7 +2837,7 @@ void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu)
 	preempt_enable();
 
 	if (kvm_vcpu_has_pmu(vcpu))
-		kvm_pmu_nested_transition(vcpu);
+		kvm_make_request(KVM_REQ_NESTED_PMU_TRANSITION, vcpu);
 }
 
 static void kvm_inject_el2_exception(struct kvm_vcpu *vcpu, u64 esr_el2,
@@ -2929,7 +2929,7 @@ static int kvm_inject_nested(struct kvm_vcpu *vcpu, u64 esr_el2,
 	preempt_enable();
 
 	if (kvm_vcpu_has_pmu(vcpu))
-		kvm_pmu_nested_transition(vcpu);
+		kvm_make_request(KVM_REQ_NESTED_PMU_TRANSITION, vcpu);
 
 	return 1;
 }

-- 
2.53.0

