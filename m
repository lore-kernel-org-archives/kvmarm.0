Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543332;
	b=i5PAhoYa4O/WSlF01ydjQYS4kxLauho+vjK25nrezQcjxe4cVnVA+aIXa2RXAhQQeINr
	 SbcD9QI/OPjvJwYp2o1fiyOAsGd0pougifHhog3uCgSppN7ghzC/NsAA8Ez4npLhvjUS0
	 d1VMHWuORyDsJpsdbV21yMr1QoKhE1zBeFIlGjXQCTDma8Tw4BiXsc+3umeOZXP+hojVS
	 6yakYXEAzdXjwltAFl4AzxxknjqtLSu9KbZzUfgFrcGijUMenO5mntOnKOgdbtStq2Ejx
	 oZnrLEaZU5cc8Zv7mDK2mtUZ3Wkw7vB5HWxMqNAXyeNXOcefucN9G7CdXix5UTVV0dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543332;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=H7ht+ivHBa3bgp5EyXgJjMZqV4Kscdpk1/jWoxV5qK8=;
	b=Q6UGyAAFh8OH8jyQbg5hpDYOteJBcfGNw+ay+cmHwOHGNwN6kiTVhQQ47ZYXLoHanNx4
	 /j6mw94GON7xApFnMz695lZSk6FygmibhCnqhVwKg3HBL9tvlgcCsCbmt/jyd+vhtXa92
	 6r8vxBplQOZacXVrLRo8cH/m8y0zaneI+gl688SEnuxJZGxOt+HhHWn02KIYikz62G2e3
	 +M8EcuA8m/AvVQ0EiKKOPLYXq6ZU8Dusn/WldUIN0n44j8P8Fg72DPERnA/6YJaFnSusc
	 drUd1zcJqdentXufe88kJUAN7F9Ssyvlq/QSx0Y1YYvWNnBgGJE88aFDdTJL/ZL4y8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=PUd8O4AI;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA38606A330
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 11:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA38606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=PUd8O4AI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798543331; x=1830079331;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=H7ht+ivHBa3bgp5EyXgJjMZqV4Kscdpk1/jWoxV5qK8=;
  b=PUd8O4AIjgIanruVyt4FT6tJnyt22X6RuXqDHdgwCVHGk9LbvhudvJIF
   eIo7k05xx/wLnWL5R18GfmVIyxwK7eYd04+748VCp1XlD9DpVfAPsCD5+
   PUvL+cM2565okwidASR16yg4QFP3lOG/YvKIlyQPAY7YPTA/iPCXCcEb9
   JnZYmS47c2pmnAoCNGv8J0U7vgTIr8KLdtelYQT+jetbmmTrdEDzP2yh/
   7Ob+c6efVDmchp6ZW+qcHoY6tKUZUj8IcBQ6h1+jO3Ivu31MxI45S8bXr
   Z1zGeULzIBTOrg+R/7n+NZ5C94uYa0gLnGtwyR6teM3fJH5Svv9nIL/+9
   g==;
X-CSE-ConnectionGUID: UpgeeIktSu24D2pVdB+3dg==
X-CSE-MsgGUID: AD42NRMcRk+0KklgpVN81g==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38328196"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:22:09 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:29761]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.54.169:2525] with esmtp (Farcaster)
 id dcba3994-5c20-418f-a4c8-95dfb9ff0aab; Tue, 29 Dec 2026 11:22:09 +0000 (UTC)
X-Farcaster-Flow-ID: dcba3994-5c20-418f-a4c8-95dfb9ff0aab
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 11:22:08 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 11:22:05 +0000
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
Subject: [PATCH 4/6] KVM: arm64: PMU: Reuse the perf event on counter and event type writes
Date: Tue, 29 Dec 2026 11:18:39 +0000
Message-ID: <20261229111841.1900768-5-epetron@amazon.de>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

A write to PMEVCNTR<n>_EL0 or PMCCNTR_EL0 only moves the point at which
the counter overflows next, and a write to PMEVTYPER<n>_EL0 or
PMCCFILTR_EL0 of the value it already holds changes nothing. We release
the perf event behind the counter and create a new one for both.

Linux writes the counter in every PMU interrupt, and the counter and its
unchanged event type on every tick for a frequency-mode event. Creating
and releasing a perf event takes the PMU's events_lock, which all vCPU
threads share. When 180 vCPUs do this at the same moment on a 192-core
machine in VHE mode, the PMU accesses of a guest tick take 110us to
330us instead of 10us.

Keep the perf event when its attributes would not change, and only set
its period. Pause it and move its count to the counter register first,
so that it starts from zero with a full period, as a new event does. The
counter still gets a new event where perf cannot do this namely
for a period that is zero or has bit 63 set, and for an event that has
no period.

perf throttles an event that takes too many interrupts in a host tick.
So far every counter write gave the counter a new event, which started
from zero. A kept event can reach the limit. The counter keeps
counting, because kvm_pmu_perf_overflow() starts the event again.

An AArch32 write sets only the lower half of a 64-bit counter. The upper
half it keeps now includes any carry from what the event has counted,
which was lost before.

Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
On a 192-core machine (Neoverse V2, VHE mode), a kvm-unit-tests guest
makes the 13 PMU accesses of a Linux tick on every vCPU at the same 1ms
boundaries. Mean per tick in us, three runs each:

                           without             with
  1 vCPU                   10.6  9.9   10.1    8.6  8.6  8.6
  180 vCPUs                278   276   325     9.3  8.6  9.2
  180 vCPUs, reads only    8.3   8.3   9.8     11.1 8.3  8.3

"Reads only" replaces the two writes by counter reads. An earlier run
gave 111, 131 and 252 for 180 vCPUs without the series. Without the
series, perf_event_create_kernel_counter() and
perf_event_release_kernel() take 0.5us each with one vCPU and 68us each
with 180.

In one 5s run each, a Linux guest with 180 vCPUs and a 4000 Hz cycles
event on each completes 74% of the work it does without the events, and
96% with the series.

kvm-unit-tests arm/pmu gives the same results with and without the
series, and the vpmu_counter_access selftest passes with it, in VHE,
nVHE and protected mode.

In nVHE mode the series makes no measurable difference: the accesses
take 58us with one vCPU and 2.9ms with 180, with or without it.

I can send the timing test to kvm-unit-tests if that is useful.

An LLM coding assistant was used for the investigation and to draft this
patch, its tests and its changelog under my guidance. I have signed off
the output.

 arch/arm64/kvm/pmu-emul.c | 81 +++++++++++++++++++++++++++++++--------
 1 file changed, 64 insertions(+), 17 deletions(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 790754d479f5..da965f867bd8 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -164,12 +164,32 @@ u64 kvm_pmu_get_counter_value(struct kvm_vcpu *vcpu, u64 select_idx)
 	return kvm_pmu_get_pmc_value(kvm_vcpu_idx_to_pmc(vcpu, select_idx));
 }
 
+/*
+ * Pause the perf event and move what it has counted into the counter
+ * register.
+ */
+static void kvm_pmu_pause_perf_event(struct kvm_pmc *pmc)
+{
+	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
+	u64 reg = counter_index_to_reg(pmc->idx);
+	u64 val;
+
+	if (!pmc->perf_event)
+		return;
+
+	val = __vcpu_sys_reg(vcpu, reg) + perf_event_pause(pmc->perf_event, true);
+	if (!kvm_pmc_is_64bit(pmc))
+		val = lower_32_bits(val);
+
+	__vcpu_assign_sys_reg(vcpu, reg, val);
+}
+
 static void kvm_pmu_set_pmc_value(struct kvm_pmc *pmc, u64 val, bool force)
 {
 	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
 	u64 reg;
 
-	kvm_pmu_release_perf_event(pmc);
+	kvm_pmu_pause_perf_event(pmc);
 
 	reg = counter_index_to_reg(pmc->idx);
 
@@ -187,7 +207,7 @@ static void kvm_pmu_set_pmc_value(struct kvm_pmc *pmc, u64 val, bool force)
 
 	__vcpu_assign_sys_reg(vcpu, reg, val);
 
-	/* Recreate the perf event to reflect the updated sample_period */
+	/* The perf event has to overflow where the new value does */
 	kvm_pmu_create_perf_event(pmc);
 }
 
@@ -236,18 +256,7 @@ static void kvm_pmu_release_perf_event(struct kvm_pmc *pmc)
  */
 static void kvm_pmu_stop_counter(struct kvm_pmc *pmc)
 {
-	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
-	u64 reg, val;
-
-	if (!pmc->perf_event)
-		return;
-
-	val = kvm_pmu_get_pmc_value(pmc);
-
-	reg = counter_index_to_reg(pmc->idx);
-
-	__vcpu_assign_sys_reg(vcpu, reg, val);
-
+	kvm_pmu_pause_perf_event(pmc);
 	kvm_pmu_release_perf_event(pmc);
 }
 
@@ -775,20 +784,56 @@ static bool kvm_pmu_perf_event_attr(struct kvm_pmc *pmc,
 	return true;
 }
 
+/*
+ * Restart the paused perf event from the counter value if it was created
+ * from @attr. Returns false if a new perf event is needed.
+ */
+static bool kvm_pmu_resume_perf_event(struct kvm_pmc *pmc,
+				      struct perf_event_attr *attr)
+{
+	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
+	struct perf_event *event = pmc->perf_event;
+	u64 val;
+
+	if (!event)
+		return false;
+
+	attr->disabled = event->attr.disabled;
+	attr->sample_period = event->attr.sample_period;
+	if (memcmp(attr, &event->attr, sizeof(*attr)))
+		return false;
+
+	val = __vcpu_sys_reg(vcpu, counter_index_to_reg(pmc->idx));
+	if (perf_event_period(event, compute_period(pmc, val)))
+		return false;
+
+	if (kvm_pmu_counter_is_enabled(pmc))
+		perf_event_enable(event);
+
+	return true;
+}
+
 /**
- * kvm_pmu_create_perf_event - create a perf event for a counter
+ * kvm_pmu_create_perf_event - create or reuse the perf event of a counter
  * @pmc: Counter context
+ *
+ * An existing perf event must be paused.
  */
 static void kvm_pmu_create_perf_event(struct kvm_pmc *pmc)
 {
 	struct perf_event *event;
 	struct perf_event_attr attr;
 
-	kvm_pmu_stop_counter(pmc);
+	if (!kvm_pmu_perf_event_attr(pmc, &attr)) {
+		kvm_pmu_release_perf_event(pmc);
+		return;
+	}
 
-	if (!kvm_pmu_perf_event_attr(pmc, &attr))
+	if (kvm_pmu_resume_perf_event(pmc, &attr))
 		return;
 
+	kvm_pmu_release_perf_event(pmc);
+
 	attr.disabled = !kvm_pmu_counter_is_enabled(pmc);
 
 	/* The sample period depends on where the counter overflows */
@@ -822,6 +867,8 @@ void kvm_pmu_set_counter_event_type(struct kvm_vcpu *vcpu, u64 data,
 	struct kvm_pmc *pmc = kvm_vcpu_idx_to_pmc(vcpu, select_idx);
 	u64 reg;
 
+	kvm_pmu_pause_perf_event(pmc);
+
 	reg = counter_index_to_evtreg(pmc->idx);
 	__vcpu_assign_sys_reg(vcpu, reg, (data & kvm_pmu_evtyper_mask(vcpu->kvm)));
 
-- 
2.53.0

