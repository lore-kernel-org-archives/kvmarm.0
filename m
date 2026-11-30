Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028512;
	b=I/ZtNYp442WmlhL2pzB7/uzMCc45pJevcUKeTloVGtUMBheCGyxFUpqwNJKk5W9RZsf4
	 54U91hrWnXx7Fll4b3FqY3ufCuzi0JaNjjvJAO6YSWMzwfhoTMZ6HJB8kMoQWzQr0mUCZ
	 s9ZdsmGI8j/6ZQPzq9996xAmHtbb8tmnEIIaoPSGf84U6MaAM3bQTWzvhHOkGy92Rl7pO
	 0lsKUzOMFHHGuG8+0Gr3T3K/Lw34Yp6rSA1N7SU2kkt0RRX3sFBv3xbQdODIzPKsvH+qu
	 fX28y3KUtmFYF8On92VHsivXTaZVOi9rc6OgE3kp72bh+JaJL/TSP2u0CFvom/8takQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1AboCuHyT/HNKRfIVcOuMV94guqhCFUPYw5L0V9TKaE=;
	b=gRxD8PCGrrJthlIeMypEfuIU4TEmt8peMsEL/mLzx/RhdzTKnbRS+YWMZ3vs+ZGI0vJd
	 OEP83Lsul3A5SImhmkbT136bZEdyJccR9NwR07S8NBGrFsIq5WbsR6buRksnFMcow+EyS
	 ujFeHR25oyywIS7VMSgkcqsPolrzBlKxqdvRLTfoEPvDVpuOwS25TDp69YuiAd9DNTm53
	 WxQekljo6/wwseXz5+E0fbOBei9Pwq1fKcjZHDuUizPuGHvq6f//6P/UPb4CvV08CdyYl
	 ctP7naChDXmuzsQykl9iV0V4XuoIVtgRZoL8mtK0tRJGXbGkJBEYaXTbcpE9bPJIByg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=F8R79cvC;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6945C606A688
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 08:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6945C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=F8R79cvC
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso96321095e9.0
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 00:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028507; x=1796633307; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AboCuHyT/HNKRfIVcOuMV94guqhCFUPYw5L0V9TKaE=;
        b=F8R79cvCqjx8Hy8UOnhHMkAmbs6JUMfWVaZEvTCYl0YVPPn5C/LXklTeFwtUP/0Bbg
         nBEuiH2aAH72Py8CN902BKi/fjM4Eh0+oxCnQ0qvVaAhu23Eq6Dceo6WyZcikzqojOV8
         jEM3vE9sgm20VFYXuaL/ROY/iWolzLikrCd8+pT7rX0ebZTuSFZ1VSpRf6ReyqiI3D+4
         UeoT1SHeWaIq7e/Up4UlKU6P5SfV/FKl0t/Bmg5trpS+SObEUlkhv0porgNIpKOQmmq1
         40nBwEE+5vJPTcCDXK3PU0p2DW9Btk8UbxBwrG1MWRpBtdp2gebayuM2nNX4uIhF7o8X
         BymA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028507; x=1796633307;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AboCuHyT/HNKRfIVcOuMV94guqhCFUPYw5L0V9TKaE=;
        b=mr1VEx2gDaugGNM7QAOGusRCLZTZEnZUMMAuAIUVX+woYMdyobnboJy4yQpYSt/t2i
         Tv29xmzPHxtRbMiMHBpg0dA16qscqATSARfrxP9o2myNbm/EhEdL2m5lpP7JpIRRt6eH
         1qaeIJcJ45YMEORwwUNTGC5rnGWu69SkVxn8Adbf7OtuFx0/Bre8sM34iaiQO3G6FM8N
         ccPOxRdsPjhQt0HAskmVoHpKrLEA/QfJJQJkV3rYNOZLYG/Rvrc7xaPnAzDL262xLfGp
         mpOChBU7zpWtum+J0XaSXzfP/gHfr5FPBf9fOuIh+nxtPkUVvL/MC5oopaE6a3Ex4b/7
         LCsg==
X-Forwarded-Encrypted: i=1; AL+hErGRNf92i/XWAK/LsHhz5ieWwUt/VnBpPLxX8aKSo5LKbuLBn4gKPGcBEPbYn67LQAEfKs2rwjE=@lists.linux.dev
X-Gm-Message-State: APuU4Z+DNhx6Yf9krpz9fOSyf+HLWIVEz5fNyY1MTZAUt7B3XWdLAGS9
	IlZX+x88ikD6u6DDJ6DPELBb/7BuWjNZE2tS6xMQhBr8alzxG4u4B6CgKXo8Y4+lI0Y=
X-Gm-Gg: AZFdTZc2VzV9edpAOqATMJd+cUyHS/QCA2oknf7micSpMWb60n1DGp4nKjiicOMLUeD
	07TYPrmFKq2ujYrlDf0S0agjm6b66Uq9SOls38uWMPua5+YRpgsu0bPp3ibc0BtDsU0KTuTqZcJ
	OFsBPQeJNATfVB0/K0raDA+ZJHGOykUcztyT+jCcAXvo7eDx8Gtn2fKlrAbaZ0o0/Y1cRqHtb8E
	tw6kckX4UjxjRNnG5EDPWb6C6YyZk+5A1I2x3Do55pggkx3YbIS92BZyYt8/UxahPjaGJKFeWQh
	WY6benbTWcfDG1T8EvuInRk37WxtjndyD4j0lU4nf5kqPskyvCztpDgfxi90ioh+8Ej1PjS7LHJ
	ZjPGAokteCQr7NUNIYpTx39ejy+EzitAeqp9IxbJYy4nyIppwR4OHdwBpUmJN/bRNNdAX2dnZ+C
	icMwJqL1ovpYAE9X4JDI3ZvrrJ5D4pmxc8urdIxqDMKnaLswu1gltGeWm5uF9qEjDbp/MCBvHRQ
	b9twrIJ9/RqKxuImr/28N3mRnQH4GEg9I96a9v1y1M+43VWDu5CjeaqBNCEUgevETVE6OTAQf7Q
	ycSwaEIBGxKsKBdIWkQ=
X-Received: by 2002:a05:600c:b8a:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bb88818156mr653208665e9.16.1796028506625;
        Mon, 30 Nov 2026 00:48:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1660666875e9.4.2026.11.30.00.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:26 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:13 +0300
Subject: [PATCH v3 1/9] KVM: arm64: nv: Use a vcpu request to reprogram the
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
Message-Id: <20261130-double_exception_v3-v3-1-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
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

