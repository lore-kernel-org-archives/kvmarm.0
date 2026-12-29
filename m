Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543367;
	b=LUx+kvenVTxzUqwgmit8YHHodY8kEc0Ow/KmBZtgHPp3J/wvT5T+rEFw+SCQNG1QdaNt
	 Wb90fs1iCYn2tiR0bwX8xTaRS66hYnyWz2wwfInbbwLGIJfdzjSrtBuaz3r615Czp6n/4
	 j0+Tr1k5vjRTtIs9BPRALc84tb317yubLEfIckYMIcJfIYAIlJ1ipnAB3fExAAowlyC4s
	 3l1RUeUVJO+T0IBfh5k2nCxBgSoaLDSg6tMLw5DuTj97QmIj3XmBRkF8IO0jpye1e3+CF
	 ExrtVp2Ch88eT/h+TejXPj0w8EQotALn4UZCIopvKX22aMf9lSh9rMNP4xlHV+TpmkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543367;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=xAB05rmspJlZBTwIVnhsNR+1kvMVXLuGgEPQg3hxPfY=;
	b=h0c1b6ST7uqbcI3T8+MnSrAg/wrYXO0mH1Oemvm9jKOIKkol8E8YDERke1p/bDBqa0qp
	 wNKgHFs3cp47EIywUzBG1Fd/BKrNzQ9jPQs0fU4PvEWO3PY5T2kC+BgXuaR/gb/VZAHcs
	 g1WxDmJZB/+ZtquLiPcQNjp8eTflMdrOhqi/AiTH5JbdFCQDdcN/PPw4G29Eyh+aipQL4
	 hTUxN9jDBt4WDnwD39fBtVxQ601SGnt7tVCQ2ahK0Ao4q+WUYggmkmb6c7f5U7n3c4zdT
	 f32eyQWG5kTYitI1xqZBuyjBf9G8Is9D2RdNiihMPCfGmu8S6eOrhC2E4BnDy5w33PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=hnjPZbkA;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340A7606A31F
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 11:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=hnjPZbkA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798543366; x=1830079366;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xAB05rmspJlZBTwIVnhsNR+1kvMVXLuGgEPQg3hxPfY=;
  b=hnjPZbkAW1oq58R3JrgU7Ty101qnMXXG+Y6ROx1rUP4KfTvFv3zj7dRR
   L8PraqspV43dzY+HgNqcwjZx4eLhD9o2MpGgkCqA29Yx0QHDkIRdfOvLe
   90MJ2miNcu6U6qg/6hvd+Wkg7RnSo/tfZxE8vk/y+un9tPF8lKFsYlaOn
   FPNLcZ/RlrnRqsxnn1cm+jS4ETM5+WAEL2eMMV6uDPCeIvCAil9Wsrh60
   ma5MzgKIqO1ATfNvXqgm0+LzJot58vvbkmgB5WEMGcj/fXnw0QfNmupyI
   zV9DPifKtaUb+5S10GOhmg3IzjHxNY6G4zI/6dT3w9bl7V4+ODXTW/SAf
   w==;
X-CSE-ConnectionGUID: zDpaFqfKTricA06xzSRJXw==
X-CSE-MsgGUID: hwkrfkI3RryWNfny+Z2Pfg==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38297988"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:22:43 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:14436]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.54.169:2525] with esmtp (Farcaster)
 id 3f21aa5a-d472-4bc5-83a5-a00f94f8aa54; Tue, 29 Dec 2026 11:22:43 +0000 (UTC)
X-Farcaster-Flow-ID: 3f21aa5a-d472-4bc5-83a5-a00f94f8aa54
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 11:22:43 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 11:22:39 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
CC: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose
	<suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, Will Deacon
	<will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Peter Zijlstra <peterz@infradead.org>, Kan Liang
	<kan.liang@linux.intel.com>, Paolo Bonzini <pbonzini@redhat.com>, "Sean
 Christopherson" <seanjc@google.com>, Shuah Khan <shuah@kernel.org>,
	<kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <nh-open-source@amazon.com>, "Evangelos
 Petrongonas" <epetron@amazon.de>
Subject: [PATCH 5/6] KVM: arm64: selftests: Test PMU counters across a vCPU thread change
Date: Tue, 29 Dec 2026 11:18:40 +0000
Message-ID: <20261229111841.1900768-6-epetron@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261229111841.1900768-1-epetron@amazon.de>
References: <20261229111841.1900768-1-epetron@amazon.de>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Run the vCPU from a second thread and check that the guest's cycle
counter keeps its value and goes on counting.

Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
An LLM coding assistant was used for the investigation and to draft this
patch, its tests and its changelog under my guidance. I have signed off
the output.

 .../selftests/kvm/arm64/vpmu_counter_access.c | 80 ++++++++++++++++++-
 1 file changed, 79 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c b/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
index 2bae8591f67a..e898cf4f5c36 100644
--- a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
+++ b/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
@@ -10,7 +10,8 @@
  * other counters.
  * It also checks if the userspace accesses to the PMU regsisters honor the
  * PMCR.N value that's set for the guest.
- * Finally, it checks the overflow status and interrupt on a counter overflow.
+ * Finally, it checks the overflow status and interrupt on a counter overflow,
+ * and that the cycle counter keeps counting when another thread runs the vCPU.
  * This test runs only when KVM_CAP_ARM_PMU_V3 is supported on the host.
  */
 #include <arch_timer.h>
@@ -806,6 +807,82 @@ static void run_overflow_test(void)
 	destroy_vpmu_vm();
 }
 
+#define NR_ROUNDS		3
+
+static void guest_count_cycles_code(void)
+{
+	int i;
+
+	/* The bits for implemented counters are reset to UNKNOWN. */
+	write_sysreg(~0ul, pmcntenclr_el0);
+	write_sysreg(~0ul, pmintenclr_el1);
+
+	/* On a host with NV, the guest runs at EL2, where a counter doesn't count by default. */
+	write_sysreg(ARMV8_PMU_INCLUDE_EL2, pmccfiltr_el0);
+	write_sysreg(CYCLE_COUNTER, pmcntenset_el0);
+	write_sysreg(ARMV8_PMU_PMCR_E | ARMV8_PMU_PMCR_LC | ARMV8_PMU_PMCR_C, pmcr_el0);
+	isb();
+
+	for (;;) {
+		for (i = 0; i < 100000; i++)
+			cpu_relax();
+		GUEST_SYNC(read_sysreg(pmccntr_el0));
+	}
+}
+
+static void *run_counting_rounds(void *arg)
+{
+	u64 *cycles = arg;
+	struct ucall uc;
+	int i;
+
+	for (i = 0; i < NR_ROUNDS; i++) {
+		vcpu_run(vpmu_vm.vcpu);
+		switch (get_ucall(vpmu_vm.vcpu, &uc)) {
+		case UCALL_ABORT:
+			REPORT_GUEST_ASSERT(uc);
+			break;
+		case UCALL_SYNC:
+			cycles[i] = uc.args[1];
+			break;
+		default:
+			TEST_FAIL("Unknown ucall %lu", uc.cmd);
+			break;
+		}
+	}
+
+	return NULL;
+}
+
+/*
+ * Run the vCPU from this thread and then from another one, and check that the
+ * cycle counter keeps its value and goes on counting.
+ */
+static void run_thread_change_test(void)
+{
+	u64 first[NR_ROUNDS], second[NR_ROUNDS];
+	pthread_t thread;
+	int i;
+
+	create_vpmu_vm(guest_count_cycles_code);
+	vcpu_device_attr_set(vpmu_vm.vcpu, KVM_ARM_VCPU_PMU_V3_CTRL,
+			     KVM_ARM_VCPU_PMU_V3_INIT, NULL);
+
+	run_counting_rounds(first);
+	kvm_pthread_create(&thread, NULL, run_counting_rounds, second);
+	kvm_pthread_join(thread, NULL);
+
+	TEST_ASSERT(second[0] >= first[NR_ROUNDS - 1],
+		    "The cycle counter lost its value when the vCPU changed thread");
+	for (i = 1; i < NR_ROUNDS; i++) {
+		TEST_ASSERT(first[i] > first[i - 1], "The cycle counter doesn't count");
+		TEST_ASSERT(second[i] > second[i - 1],
+			    "The cycle counter stopped when the vCPU changed thread");
+	}
+
+	destroy_vpmu_vm();
+}
+
 /*
  * Return the default number of implemented PMU event counters excluding
  * the cycle counter (i.e. PMCR_EL0.N value) for the guest.
@@ -853,6 +930,7 @@ int main(void)
 		run_error_test(i);
 
 	run_overflow_test();
+	run_thread_change_test();
 
 	return 0;
 }
-- 
2.53.0

