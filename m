Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013373;
	b=gs4ud4PddQQELPglEHnpjNuqxNk3AohyP02RISI7CtVZExQF5JBr7O8ZafSg0+lTcJsY
	 Zc9Dw7Klqba4/Vk/XLbo1V53mGlv4j9NU0Bej1vI5nE3RO3X56Pn4V9dE62jakDyE4kFJ
	 rTLh6yHcNEd2YJ9Me5CO60C4rEVLLDMP+L33Xhz2r1MyP9qmClY95JoqmgC5r01sFkfjl
	 N6xPqJR3d8oxUM9vM/SrX8TdAIK5f7EO1AOkQzn/OGRO2bJaznTWx7ckLwuyh3Cf4HCFi
	 xIsKPpGbjyxOO6gRxQX6RxcuRJk+ZER4IrbtMTmZMQEcYjLxp+yjWQw4cmgjEKUbXpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ejgl9wZ0Pi4pTQQYIQUtH96aY4bADG045jRYdvWrw58=;
	b=FvEOGVAGWuXW2gBdsdZCLlX4bEM5DbXPz45zXlk6vZ5pZAIUevg/yC5uLhQOX2SBhfdl
	 1lwU4RhQy0ebCr5VAg7Y/x+XeUO83fEJPNJ6739atjhpq+5m5LGwRcwG9WdII1eHhGe7V
	 LBq0I+Qe5jlsbXvJK7cGE8kygy8tluG43rwAwAp2j+QhEVW8PD1i1dqdwxEH3wMCizsyq
	 xJaLX6L/Xcjj0gzeMoxgiJK//bYPQQfobPW69GHi6S7Ky9qcwgD3+mh5WpoPP+IcfEBau
	 bWC9EJQcNBb3Kxmza3gWY3sS3AhEbFkcjn8/3rvMDcBdX718UFOkwzBfiSBgX70+DYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kMQo2X6p;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB1F606A684
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB1F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kMQo2X6p
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cc89e86e4dso1518823b6e.2
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013372; x=1797618172; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ejgl9wZ0Pi4pTQQYIQUtH96aY4bADG045jRYdvWrw58=;
        b=kMQo2X6pvlxZ64f+RCsXMLGqDJIpIC/oGBlVuZAumvqCwGiQHP9czfhDfQtazarVhq
         e4QlL6tnCtwYBQaNRq7dkwKQAKKfHhWK1xDEiEeSlenaF9D6+bCSW4fidMvs11tAsdc0
         lhxcUcdO3zvO4Y9ir6WkBtgfvDaVmM5+5mpDdGQ2eysRt/caPB+z/jW2VrctA2/UjZuQ
         0Lb+Cdum+p8miiScOPwmUd//EDhNiR72HwvkOFvxwHLA/tUVedyI0O4aVWj0tz0uzVfK
         9NhWFdqTBd3ZOoTS9Tt858pfh2pz7ypBgh5TX3IMZqtyGKshARH57sVWJ3FL6iPmjvX1
         HIkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013372; x=1797618172;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ejgl9wZ0Pi4pTQQYIQUtH96aY4bADG045jRYdvWrw58=;
        b=QYvsRE6CZAlcgf44ZHUz55QYuxXnpTCSD5EtodJ7e9C5R0dOVG8DfKH1S6B9SbC5MV
         zTg1v/NB6sEraXNffMobF/zCH2so6LHhGKHSWuZtiiootrWC5JEOo8z3JQhgqMmdI+nG
         FhVrNmX9jNrItSX9L3dzMOL5ykvKIf1NUXp2GECzVHDSzEQJGuWkkAIaaT4Z48kn0di1
         V/euM2c+o4XmdVO8UFTvoso3liaT28hxetqRs3xNdYNytyL9ShT5HCyZjqDxxB71eX7Y
         D/P0KV8HfOLx/+fK2DyiuVzt8emX7a410BtYFiEWTW/L6bzwUj3ErEeXASXCN1lAtjQL
         SvvQ==
X-Forwarded-Encrypted: i=1; AL+hErE6XKf/pdafL4oOO9Xg6rQRUCpO0vZJ8n81NB0ePAKfoKDg7GdSxYcQ4SdIe9rCDXf7bEeKVMo=@lists.linux.dev
X-Gm-Message-State: APuU4Z8ktEAS2iKgv+nTLCuAzfbybYF7hDAQbEe3iaq9F0hYOiswvvie
	r1dhGFqftbdld32+GdY4U3SrzoRbUxR8grBHDWjb7RhXpqtEM5udO1fZjH+wZYL33JLxnWs+U8a
	Z3F9i9UczY8vY3HVWQGpp7sTciA==
X-Received: from iong16.prod.google.com ([2002:a5d:8c90:0:b0:9b6:e72f:c47b])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1583:b0:571:c073:74a1 with SMTP id 5614622812f47-57fc5e791b8mr3776390b6e.6.1797013371618;
 Fri, 11 Dec 2026 10:22:51 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:19 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-13-coltonlewis@google.com>
Subject: [PATCH v11 12/31] KVM: arm64: Set up FGT for Partitioned PMU
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

In order to gain the best performance benefit from partitioning the
PMU, utilize fine grain traps (FEAT_FGT and FEAT_FGT2) to avoid
trapping common PMU register accesses by the guest to remove that
overhead.

Untrapped:
- PMCR_EL0
- PMUSERENR_EL0 (outside nested hypervisor context)
- PMSELR_EL0
- PMCCNTR_EL0
- PMCNTEN_EL0
- PMINTEN_EL1
- PMEVCNTRn_EL0

These are safe to untrap because writing MDCR_EL2.HPMN as this series
will do limits the effect of writes to any of these registers to the
partition of counters 0..HPMN-1. Reads from these registers will not
leak information from between guests as all these registers are
context swapped by a later patch in this series. Reads from these
registers also do not leak any information about the host's hardware
beyond what is promised by PMUv3.

Trapped:
- PMOVS_EL0
- PMEVTYPERn_EL0
- PMCCFILTR_EL0
- PMICNTR_EL0
- PMICFILTR_EL0
- PMCEIDn_EL0
- PMMIR_EL1
- PMUSERENR_EL0 (in nested hypervisor context: writes always, reads when
  guest MDCR_EL2.TPM is set)

PMOVS remains trapped so KVM can track overflow IRQs that will need to
be injected into the guest.

PMICNTR and PMICFILTR remain trapped because KVM is not handling them
yet.

PMEVTYPERn remains trapped so KVM can limit which events guests can
count, such as disallowing counting at EL2. PMCCFILTR and PMICFILTR
are special cases of the same.

PMCEIDn and PMMIR remain trapped because they can leak information
specific to the host hardware implementation.

Under nested virtualization, a VHE L1 hypervisor executes both vEL2 and
L1's userspace (EL0 with HCR_EL2.TGE=1) inside is_hyp_ctxt(vcpu) without
exiting to L0 across ERET and SVC transitions. Trap PMUSERENR_EL0 writes
via HDFGWTR_EL2 in is_hyp_ctxt() so L0 can recompute MDCR_EL2 traps
whenever L1 enables or disables EL0 PMU access, and trap PMUSERENR_EL0
reads via HDFGRTR_EL2 when guest MDCR_EL2.TPM is set so MRS PMUSERENR_EL0
from L1's userspace is forwarded to L1.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/config.c | 58 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 55 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
index 6f668148ccc11..53b753e81de85 100644
--- a/arch/arm64/kvm/config.c
+++ b/arch/arm64/kvm/config.c
@@ -1893,12 +1893,64 @@ static void __compute_hfgwtr(struct kvm_vcpu *vcpu)
 		*vcpu_fgt(vcpu, HFGWTR_EL2) |= HFGWTR_EL2_TCR_EL1;
 }
 
+static void __compute_hdfgrtr(struct kvm_vcpu *vcpu)
+{
+	__compute_fgt(vcpu, HDFGRTR_EL2);
+
+	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
+		u64 set = HDFGRTR_EL2_PMOVS |
+			  HDFGRTR_EL2_PMCCFILTR_EL0 |
+			  HDFGRTR_EL2_PMEVTYPERn_EL0 |
+			  HDFGRTR_EL2_PMCEIDn_EL0 |
+			  HDFGRTR_EL2_PMMIR_EL1;
+
+		if (is_hyp_ctxt(vcpu) &&
+		    (__vcpu_sys_reg(vcpu, MDCR_EL2) & MDCR_EL2_TPM))
+			set |= HDFGRTR_EL2_PMUSERENR_EL0;
+
+		*vcpu_fgt(vcpu, HDFGRTR_EL2) |= set;
+	}
+}
+
 static void __compute_hdfgwtr(struct kvm_vcpu *vcpu)
 {
 	__compute_fgt(vcpu, HDFGWTR_EL2);
 
 	if (is_hyp_ctxt(vcpu))
 		*vcpu_fgt(vcpu, HDFGWTR_EL2) |= HDFGWTR_EL2_MDSCR_EL1;
+
+	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
+		u64 set = HDFGWTR_EL2_PMOVS |
+			  HDFGWTR_EL2_PMCCFILTR_EL0 |
+			  HDFGWTR_EL2_PMEVTYPERn_EL0;
+
+		if (is_hyp_ctxt(vcpu))
+			set |= HDFGWTR_EL2_PMUSERENR_EL0;
+
+		*vcpu_fgt(vcpu, HDFGWTR_EL2) |= set;
+	}
+}
+
+static void __compute_hdfgrtr2(struct kvm_vcpu *vcpu)
+{
+	__compute_fgt(vcpu, HDFGRTR2_EL2);
+
+	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
+		*vcpu_fgt(vcpu, HDFGRTR2_EL2) &=
+			~(HDFGRTR2_EL2_nPMICFILTR_EL0 |
+			  HDFGRTR2_EL2_nPMICNTR_EL0);
+	}
+}
+
+static void __compute_hdfgwtr2(struct kvm_vcpu *vcpu)
+{
+	__compute_fgt(vcpu, HDFGWTR2_EL2);
+
+	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
+		*vcpu_fgt(vcpu, HDFGWTR2_EL2) &=
+			~(HDFGWTR2_EL2_nPMICFILTR_EL0 |
+			  HDFGWTR2_EL2_nPMICNTR_EL0);
+	}
 }
 
 static void __compute_ich_hfgrtr(struct kvm_vcpu *vcpu)
@@ -1935,7 +1987,7 @@ void kvm_vcpu_load_fgt(struct kvm_vcpu *vcpu)
 	__compute_fgt(vcpu, HFGRTR_EL2);
 	__compute_hfgwtr(vcpu);
 	__compute_fgt(vcpu, HFGITR_EL2);
-	__compute_fgt(vcpu, HDFGRTR_EL2);
+	__compute_hdfgrtr(vcpu);
 	__compute_hdfgwtr(vcpu);
 	__compute_fgt(vcpu, HAFGRTR_EL2);
 
@@ -1943,8 +1995,8 @@ void kvm_vcpu_load_fgt(struct kvm_vcpu *vcpu)
 		__compute_fgt(vcpu, HFGRTR2_EL2);
 		__compute_fgt(vcpu, HFGWTR2_EL2);
 		__compute_fgt(vcpu, HFGITR2_EL2);
-		__compute_fgt(vcpu, HDFGRTR2_EL2);
-		__compute_fgt(vcpu, HDFGWTR2_EL2);
+		__compute_hdfgrtr2(vcpu);
+		__compute_hdfgwtr2(vcpu);
 	}
 
 	if (cpus_have_final_cap(ARM64_HAS_GICV5_CPUIF)) {
-- 
2.56.1.987.g2ec0ab4260-goog

