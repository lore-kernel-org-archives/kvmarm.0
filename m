Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013403;
	b=zbOblfaJH1lYGDxTONDGl62AX/rl3JJMnF1Czfb2i1bY7rR6axy5eEgQwr4WkqlblZBR
	 lVnal4ycEHM8uTxtYyrIc0F9K19nbr3ootXPXgwZCYGhzyevHF8uEvl+T3HpQvVJqYAIa
	 mLeO1M4Tk7+oYOMIsrsD5yoouPmRLxzlhLpcr2ydlr5i9K8irLQiYfz8EeeKuQWiZyexl
	 ewS1L//J6q6Oin4aubNwXvd+xVk3oEwVx9KpZq1xg97cXxO+5PO9G6vtK3mtAKzJZJ736
	 T3iKlDRExRyN6Vu0IYj1lJbwWGmr06vUOUcaKEnZuk83d9OECODzN5mJky8A1fkt8MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sTCAo6h0Q7xnIdj9py8Ds9NPC11S7kN6fHjcnKofCXk=;
	b=a/OBVrTEteN0Vy2F3ELnrRGFuj8Jx6D5NwVcpFZ4Jgi8k/h8r0Jkyujk1ITTxiSVXQ25
	 sJsQAC6IWMsWDc9WEFG3hWaICZLa0Rc+uNYXeSZL/XIwyqKk5CV7dpSCD7cuoOROhPM6O
	 umCMbqzPPIvsG21jyMhL+hlH8vz/CkcaCMuI1UyWxXBL3Yo+Y287tC//6IFFsVJsCBOqA
	 aoV+WP88TuXLLEByhLm4RJ7ynfTJQt9z4xadYlZc0OTsKck50e8KHgMACAgirtFHHmyuk
	 sW73Q0iBiZc+UPs48hypYTDsAo64r6E/LqY5DpxAXuy9qggjpob5cl7Fx7rCs5h+nBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="WlT/EtRT";
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46A16070026
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C46A16070026
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WlT/EtRT
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-571bc0b66d7so1605528b6e.3
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013402; x=1797618202; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sTCAo6h0Q7xnIdj9py8Ds9NPC11S7kN6fHjcnKofCXk=;
        b=WlT/EtRTOdUfD4dr2YGUZpxkaHsAKAMcAD2LNdE0hJ1xAsxedZBM0Gd1EMJ3ormddn
         ZvGMuUqWCEYb5PbxjejOhwUbf593cp0NBKajDDRr0YUjsT4BQUpB4PfYrCPm4VEtF7i8
         mLrQ1h0tO5wh5HNQJ+wUqQbZR8dfYrBIyyMn+bmmOPtyzdhpKW24N6lLXZ6Gqp5f0eQX
         6BmAmhpu7UJOm3248fbQ6vilb5ruv96kgnNnRG4Nt6ZDrzgvCnuJY4BaUgHWlK8FPe8R
         AW4VeXLM7UrUZojhWXLi3VcETZv6jQR4rtkIjtJPMLf2Zg+86Q+OHSdSDgFbU3qcC0yF
         XHuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013402; x=1797618202;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sTCAo6h0Q7xnIdj9py8Ds9NPC11S7kN6fHjcnKofCXk=;
        b=c+m9jBdpIGysMXNfLkHvUzVBBhFJ1TAwq9Nn+4zdRkhXgO3FxdZgfg6IBfI+5UjNwG
         SKT+AT0E1IBjlmZlwvGF+/UzI8TcoSQxRxZbWXYxdFESn3zh0CK1GbRFSxQvFL9OqpCm
         7jk/yHoB7z64AyUAflaqvNLULRy7bju5P5ITqyKlkv/TzE2Y6Ll2O3XTMIGYVnlyJq9p
         meZJcMP/PP/o7zX8nuI65tyNaW0utTDZw4AAbw26Oxx6WN2k3WuHJaJe8TyfO0II0fwv
         1JaN+afuyj/ejnIQOAOHrr/KqLdPVoFQ4A8j0bBZEZjxeM7kiNVoNzPj6MWY+4F2qdny
         syHg==
X-Forwarded-Encrypted: i=1; AL+hErFE3W5sGwH6OZbGl0O/tx5rjlipfjzPODjtD3NPT6ajtuuPUIv/J86L7/aBK0s4qdvs6QMsOb8=@lists.linux.dev
X-Gm-Message-State: APuU4Z+4f/CqrEBntuNtoXu7zmu/EwG9dZkZ3mpciVv8TT9OVDZUMh2W
	YKsCSXOhzWN2eL9jK9jmVSGoGQDGg7TlJv85vNtChhJAspb/CEoU+5ltk+YyXCEE4JHDhhI3zDe
	BUcDMtJcKBrER4gJfDdhSrhnQpA==
X-Received: from japq13.prod.google.com ([2002:a05:6638:40d:b0:621:aeff:7855])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4705:b0:4a1:296:adec with SMTP id 5614622812f47-57fc6289063mr4054142b6e.15.1797013401537;
 Fri, 11 Dec 2026 10:23:21 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:38 +0000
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
Message-ID: <20261211182238.2460233-32-coltonlewis@google.com>
Subject: [PATCH v11 31/31] KVM: arm64: selftests: Add test case for
 Partitioned PMU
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

Extend arm64/vpmu_counter_access to run all PMU counter access,
PMCR.N validation, and overflow interrupt tests against both the
emulated vPMU and the Partitioned PMU.

Introduce enum pmu_impl (EMULATED vs. PARTITIONED) and thread it
through the test setup helpers to configure
KVM_ARM_VCPU_PMU_V3_ENABLE_PARTITION and
KVM_ARM_VCPU_PMU_V3_SET_NR_COUNTERS when testing the Partitioned PMU.

Exercise PMCCFILTR_EL0 and live PMCCNTR_EL0 counting before validating
unimplemented counters so that Partitioned PMU vCPUs transition to
VCPU_PMU_ACCESS_GUEST_OWNED even when PMCR_EL0.N == 0. On hosts without
FEAT_HPMN0, allow n == 0 whenever max_counters >= 2 and verify that
counter 0 (hidden behind traps while physical MDCR_EL2.HPMN == 1) still
raises UNDEFINED on direct and indirect accesses and is RAZ/WI in the
bitmap and software-increment registers.

Skip out-of-bounds counter access exception tests for other counters
when the PMU is partitioned, as hardware does not guarantee an UNDEFINED
exception on accesses to counters >= MDCR_EL2.HPMN.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 .../selftests/kvm/arm64/vpmu_counter_access.c | 217 +++++++++++++++---
 1 file changed, 181 insertions(+), 36 deletions(-)

diff --git a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c b/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
index 22223395969e0..9028d08806540 100644
--- a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
+++ b/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
@@ -25,12 +25,28 @@
 /* The cycle counter bit position that's common among the PMU registers */
 #define ARMV8_PMU_CYCLE_IDX		31
 
+enum pmu_impl {
+	EMULATED,
+	PARTITIONED
+};
+
+const char *pmu_impl_str[] = {
+	"Emulated",
+	"Partitioned"
+};
+
 struct vpmu_vm {
 	struct kvm_vm *vm;
 	struct kvm_vcpu *vcpu;
 };
 
+struct guest_context {
+	bool pmu_partitioned;
+	bool has_hpmn0;
+};
+
 static struct vpmu_vm vpmu_vm;
+static struct guest_context guest_context;
 
 struct pmreg_sets {
 	u64 set_reg_id;
@@ -331,19 +347,78 @@ static void test_access_invalid_pmc_regs(struct pmc_accessor *acc, int pmc_idx)
 	/*
 	 * Reading/writing the event count/type registers should cause
 	 * an UNDEFINED exception.
+	 *
+	 * On a Partitioned PMU hardware does not guarantee UNDEFINED for
+	 * counters >= MDCR_EL2.HPMN. However, when PMCR_EL0.N == 0 on a host
+	 * without FEAT_HPMN0, KVM programs HPMN = 1 and hides counter 0 behind
+	 * traps, so accessing counter 0 must still raise UNDEFINED.
 	 */
-	TEST_EXCEPTION(ESR_ELx_EC_UNKNOWN, acc->read_cntr(pmc_idx));
-	TEST_EXCEPTION(ESR_ELx_EC_UNKNOWN, acc->write_cntr(pmc_idx, 0));
-	TEST_EXCEPTION(ESR_ELx_EC_UNKNOWN, acc->read_typer(pmc_idx));
-	TEST_EXCEPTION(ESR_ELx_EC_UNKNOWN, acc->write_typer(pmc_idx, 0));
+	if (!guest_context.pmu_partitioned ||
+	    (!guest_context.has_hpmn0 && pmc_idx == 0)) {
+		TEST_EXCEPTION(ESR_ELx_EC_UNKNOWN, acc->read_cntr(pmc_idx));
+		TEST_EXCEPTION(ESR_ELx_EC_UNKNOWN, acc->write_cntr(pmc_idx, 0));
+		TEST_EXCEPTION(ESR_ELx_EC_UNKNOWN, acc->read_typer(pmc_idx));
+		TEST_EXCEPTION(ESR_ELx_EC_UNKNOWN, acc->write_typer(pmc_idx, 0));
+	}
 	/*
-	 * The bit corresponding to the (unimplemented) counter in
-	 * {PMCNTEN,PMINTEN,PMOVS}{SET,CLR} registers should be RAZ.
+	 * Software increment on an unimplemented counter should be WI, and the
+	 * bit corresponding to the counter in {PMCNTEN,PMINTEN,PMOVS}{SET,CLR}
+	 * registers should be RAZ.
 	 */
+	write_sysreg(BIT(pmc_idx), pmswinc_el0);
+	isb();
 	test_bitmap_pmu_regs(pmc_idx, 1);
 	test_bitmap_pmu_regs(pmc_idx, 0);
 }
 
+static void test_cycle_counter(u64 expected_pmcr_n)
+{
+	u64 filtr = ARMV8_PMU_EXCLUDE_EL0;
+	u64 pmcr, val;
+	int i;
+
+	if (get_current_el() == 2)
+		filtr |= ARMV8_PMU_INCLUDE_EL2;
+
+	/*
+	 * Verify PMCCFILTR_EL0 read/write and live PMCCNTR_EL0 counting.
+	 * On Partitioned PMU this also transitions the vCPU to
+	 * VCPU_PMU_ACCESS_GUEST_OWNED even when expected_pmcr_n == 0 so
+	 * subsequent unimplemented counter checks exercise hardware traps.
+	 */
+	write_sysreg(filtr, pmccfiltr_el0);
+	isb();
+	val = read_sysreg(pmccfiltr_el0);
+	__GUEST_ASSERT(val == filtr,
+		       "Unexpected PMCCFILTR_EL0: 0x%lx (expected 0x%lx)",
+		       val, filtr);
+
+	pmcr = read_sysreg(pmcr_el0) & ~ARMV8_PMU_PMCR_E;
+	write_sysreg(pmcr, pmcr_el0);
+	write_sysreg(0, pmccntr_el0);
+	write_sysreg(BIT(ARMV8_PMU_CYCLE_IDX), pmcntenset_el0);
+	isb();
+
+	write_sysreg(pmcr | ARMV8_PMU_PMCR_E, pmcr_el0);
+	isb();
+
+	__GUEST_ASSERT(get_pmcr_n(read_sysreg(pmcr_el0)) == expected_pmcr_n,
+		       "Expected PMCR.N: 0x%lx, PMCR.N: 0x%lx",
+		       expected_pmcr_n, get_pmcr_n(read_sysreg(pmcr_el0)));
+
+	for (i = 0; i < 10000; i++)
+		asm volatile("nop");
+	isb();
+
+	val = read_sysreg(pmccntr_el0);
+	__GUEST_ASSERT(val > 0, "Cycle counter did not advance (0x%lx)", val);
+
+	write_sysreg(pmcr, pmcr_el0);
+	write_sysreg(BIT(ARMV8_PMU_CYCLE_IDX), pmcntenclr_el0);
+	write_sysreg(BIT(ARMV8_PMU_CYCLE_IDX), pmovsclr_el0);
+	isb();
+}
+
 /*
  * The guest is configured with PMUv3 with @expected_pmcr_n number of
  * event counters.
@@ -386,6 +461,8 @@ static void guest_code(u64 expected_pmcr_n)
 			test_access_pmc_regs(&pmc_accessors[i], pmc);
 	}
 
+	test_cycle_counter(expected_pmcr_n);
+
 	/*
 	 * Tests for reading/writing PMU registers for unimplemented counters.
 	 * Use each combination of PMEV{CNTR,TYPER}<n>_EL0 accessor functions.
@@ -399,7 +476,7 @@ static void guest_code(u64 expected_pmcr_n)
 }
 
 /* Create a VM that has one vCPU with PMUv3 configured. */
-static void create_vpmu_vm(void *guest_code)
+static void create_vpmu_vm(void *guest_code, enum pmu_impl impl)
 {
 	struct kvm_vcpu_init init;
 	u8 pmuver, ec;
@@ -409,6 +486,13 @@ static void create_vpmu_vm(void *guest_code)
 		.attr = KVM_ARM_VCPU_PMU_V3_IRQ,
 		.addr = (u64)&irq,
 	};
+	u32 partition = (impl == PARTITIONED);
+	struct kvm_device_attr part_attr = {
+		.group = KVM_ARM_VCPU_PMU_V3_CTRL,
+		.attr = KVM_ARM_VCPU_PMU_V3_ENABLE_PARTITION,
+		.addr = (uint64_t)&partition
+	};
+	int ret;
 
 	/* The test creates the vpmu_vm multiple times. Ensure a clean state */
 	memset(&vpmu_vm, 0, sizeof(vpmu_vm));
@@ -434,8 +518,19 @@ static void create_vpmu_vm(void *guest_code)
 	TEST_ASSERT(pmuver != ID_AA64DFR0_EL1_PMUVer_IMP_DEF &&
 		    pmuver >= ID_AA64DFR0_EL1_PMUVer_IMP,
 		    "Unexpected PMUVER (0x%x) on the vCPU with PMUv3", pmuver);
+	guest_context.has_hpmn0 = FIELD_GET(ID_AA64DFR0_EL1_HPMN0, dfr0) >=
+				  ID_AA64DFR0_EL1_HPMN0_IMP;
 
 	vcpu_ioctl(vpmu_vm.vcpu, KVM_SET_DEVICE_ATTR, &irq_attr);
+
+	ret = __vcpu_has_device_attr(vpmu_vm.vcpu, KVM_ARM_VCPU_PMU_V3_CTRL,
+				     KVM_ARM_VCPU_PMU_V3_ENABLE_PARTITION);
+	if (!ret) {
+		vcpu_ioctl(vpmu_vm.vcpu, KVM_SET_DEVICE_ATTR, &part_attr);
+		guest_context.pmu_partitioned = partition;
+		pr_debug("Set PMU partitioning: %d\n", partition);
+	}
+
 }
 
 static void destroy_vpmu_vm(void)
@@ -461,13 +556,15 @@ static void run_vcpu(struct kvm_vcpu *vcpu, u64 pmcr_n)
 	}
 }
 
-static void test_create_vpmu_vm_with_nr_counters(unsigned int nr_counters, bool expect_fail)
+static void test_create_vpmu_vm_with_nr_counters(unsigned int nr_counters,
+						 enum pmu_impl impl,
+						 bool expect_fail)
 {
 	struct kvm_vcpu *vcpu;
 	unsigned int prev;
 	int ret;
 
-	create_vpmu_vm(guest_code);
+	create_vpmu_vm(guest_code, impl);
 	vcpu = vpmu_vm.vcpu;
 
 	prev = get_pmcr_n(vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_PMCR_EL0)));
@@ -475,21 +572,24 @@ static void test_create_vpmu_vm_with_nr_counters(unsigned int nr_counters, bool
 	ret = __vcpu_device_attr_set(vcpu, KVM_ARM_VCPU_PMU_V3_CTRL,
 				     KVM_ARM_VCPU_PMU_V3_SET_NR_COUNTERS, &nr_counters);
 
-	if (expect_fail)
+	if (expect_fail) {
 		TEST_ASSERT(ret && errno == EINVAL,
-			    "Setting more PMU counters (%u) than available (%u) unexpectedly succeeded",
+			    "Setting invalid PMU counter count (%u, default %u) unexpectedly succeeded",
 			    nr_counters, prev);
-	else
-		TEST_ASSERT(!ret, KVM_IOCTL_ERROR(KVM_SET_DEVICE_ATTR, ret));
+		return;
+	}
+
+	TEST_ASSERT(!ret, KVM_IOCTL_ERROR(KVM_SET_DEVICE_ATTR, ret));
 
 	vcpu_device_attr_set(vcpu, KVM_ARM_VCPU_PMU_V3_CTRL, KVM_ARM_VCPU_PMU_V3_INIT, NULL);
+	sync_global_to_guest(vpmu_vm.vm, guest_context);
 }
 
 /*
  * Create a guest with one vCPU, set the PMCR_EL0.N for the vCPU to @pmcr_n,
  * and run the test.
  */
-static void run_access_test(u64 pmcr_n)
+static void run_access_test(u64 pmcr_n, enum pmu_impl impl)
 {
 	u64 sp;
 	struct kvm_vcpu *vcpu;
@@ -497,7 +597,7 @@ static void run_access_test(u64 pmcr_n)
 
 	pr_debug("Test with pmcr_n %lu\n", pmcr_n);
 
-	test_create_vpmu_vm_with_nr_counters(pmcr_n, false);
+	test_create_vpmu_vm_with_nr_counters(pmcr_n, impl, false);
 	vcpu = vpmu_vm.vcpu;
 
 	/* Save the initial sp to restore them later to run the guest again */
@@ -531,14 +631,14 @@ static struct pmreg_sets validity_check_reg_sets[] = {
  * Create a VM, and check if KVM handles the userspace accesses of
  * the PMU register sets in @validity_check_reg_sets[] correctly.
  */
-static void run_pmregs_validity_test(u64 pmcr_n)
+static void run_pmregs_validity_test(u64 pmcr_n, enum pmu_impl impl)
 {
 	int i;
 	struct kvm_vcpu *vcpu;
 	u64 set_reg_id, clr_reg_id, reg_val;
 	u64 valid_counters_mask, max_counters_mask;
 
-	test_create_vpmu_vm_with_nr_counters(pmcr_n, false);
+	test_create_vpmu_vm_with_nr_counters(pmcr_n, impl, false);
 	vcpu = vpmu_vm.vcpu;
 
 	valid_counters_mask = get_counters_mask(pmcr_n);
@@ -585,14 +685,13 @@ static void run_pmregs_validity_test(u64 pmcr_n)
 
 /*
  * Create a guest with one vCPU, and attempt to set the PMCR_EL0.N for
- * the vCPU to @pmcr_n, which is larger than the host value.
- * The attempt should fail as @pmcr_n is too big to set for the vCPU.
+ * the vCPU to an invalid @pmcr_n value.
  */
-static void run_error_test(u64 pmcr_n)
+static void run_error_test(u64 pmcr_n, enum pmu_impl impl)
 {
-	pr_debug("Error test with pmcr_n %lu (larger than the host)\n", pmcr_n);
+	pr_debug("Error test with pmcr_n %lu\n", pmcr_n);
 
-	test_create_vpmu_vm_with_nr_counters(pmcr_n, true);
+	test_create_vpmu_vm_with_nr_counters(pmcr_n, impl, true);
 	destroy_vpmu_vm();
 }
 
@@ -600,21 +699,26 @@ static void run_error_test(u64 pmcr_n)
  * Return the default number of implemented PMU event counters excluding
  * the cycle counter (i.e. PMCR_EL0.N value) for the guest.
  */
-static u64 get_pmcr_n_limit(void)
+static u64 get_pmcr_n_limit(enum pmu_impl impl)
 {
-	u64 pmcr;
+	u64 pmcr, n;
 
-	create_vpmu_vm(guest_code);
+	create_vpmu_vm(guest_code, impl);
 	pmcr = vcpu_get_reg(vpmu_vm.vcpu, KVM_ARM64_SYS_REG(SYS_PMCR_EL0));
 	destroy_vpmu_vm();
-	return get_pmcr_n(pmcr);
+
+	n = get_pmcr_n(pmcr);
+	if (impl == PARTITIONED && n > 0)
+		return n - 1;
+
+	return n;
 }
 
 static bool kvm_supports_nr_counters_attr(void)
 {
 	bool supported;
 
-	create_vpmu_vm(NULL);
+	create_vpmu_vm(NULL, EMULATED);
 	supported = !__vcpu_has_device_attr(vpmu_vm.vcpu, KVM_ARM_VCPU_PMU_V3_CTRL,
 					    KVM_ARM_VCPU_PMU_V3_SET_NR_COUNTERS);
 	destroy_vpmu_vm();
@@ -622,22 +726,63 @@ static bool kvm_supports_nr_counters_attr(void)
 	return supported;
 }
 
-int main(void)
+static bool kvm_supports_partition_attr(void)
 {
-	u64 i, pmcr_n;
+	bool supported;
 
+	create_vpmu_vm(NULL, EMULATED);
+	supported = !__vcpu_has_device_attr(vpmu_vm.vcpu, KVM_ARM_VCPU_PMU_V3_CTRL,
+					    KVM_ARM_VCPU_PMU_V3_ENABLE_PARTITION);
+	destroy_vpmu_vm();
+
+	return supported;
+}
+
+static bool kvm_supports_hpmn0(void)
+{
+	u64 dfr0;
+
+	create_vpmu_vm(NULL, EMULATED);
+	dfr0 = vcpu_get_reg(vpmu_vm.vcpu, KVM_ARM64_SYS_REG(SYS_ID_AA64DFR0_EL1));
+	destroy_vpmu_vm();
+
+	return FIELD_GET(ID_AA64DFR0_EL1_HPMN0, dfr0) >= ID_AA64DFR0_EL1_HPMN0_IMP;
+}
+
+void test_pmu(enum pmu_impl impl)
+{
+	u64 i, min_n = 0, pmcr_n;
+
+	pr_info("Testing PMU: Implementation = %s\n", pmu_impl_str[impl]);
+
+	pmcr_n = get_pmcr_n_limit(impl);
+	pr_debug("PMCR_EL0.N: Limit = %lu\n", pmcr_n);
+
+	if (impl == PARTITIONED && !kvm_supports_hpmn0() &&
+	    get_pmcr_n_limit(EMULATED) < 2) {
+		run_error_test(0, impl);
+		min_n = 1;
+	}
+
+	for (i = min_n; i <= pmcr_n; i++) {
+		run_access_test(i, impl);
+		run_pmregs_validity_test(i, impl);
+	}
+
+	for (i = pmcr_n + 1; i < ARMV8_PMU_MAX_COUNTERS; i++)
+		run_error_test(i, impl);
+}
+
+int main(void)
+{
 	TEST_REQUIRE(kvm_has_cap(KVM_CAP_ARM_PMU_V3));
 	TEST_REQUIRE(kvm_supports_vgic_v3());
 	TEST_REQUIRE(kvm_supports_nr_counters_attr());
 
-	pmcr_n = get_pmcr_n_limit();
-	for (i = 0; i <= pmcr_n; i++) {
-		run_access_test(i);
-		run_pmregs_validity_test(i);
-	}
+	test_pmu(EMULATED);
 
-	for (i = pmcr_n + 1; i < ARMV8_PMU_MAX_COUNTERS; i++)
-		run_error_test(i);
+	if (kvm_supports_partition_attr() && get_pmcr_n_limit(EMULATED) > 0)
+		test_pmu(PARTITIONED);
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

