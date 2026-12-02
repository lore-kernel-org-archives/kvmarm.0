Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220779;
	b=Q5D5NyMt+piq8QtQKpKpheVet9bJoEXGFNGq8xDPvvJ3X6x+Fg0oqa2wPmNDujME8lwS
	 B5T+T4kEcQnekHUcrPcuL0eo1YVsj5GmymXCz+UAaAvzINWznSv+qoOBc7m2TBF7hwf5T
	 r6irRtqyyRFl4c6PjmYphJKbutNFRWe2fdhthZ2eJ7VEzcNExzCrHgV44aEDHGTJfOuSL
	 4yieYfb+CU0FnQx3ILzWy2Ib9/sWSncoAMlHNVwVthILrTHFh4GieZc49LQsIaNPThlAs
	 gicfEFkWDpnixOWkOgzknBk3kTvxM05/qRrmzcdGqLrl7vJ3vVhfutwYirzux8fEGew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QGXLSRhpumibq41x2RRxRFbfvjyOhsfYz4s8B6xCeIs=;
	b=HxGFt/Jvl1E8M3bYimtQKzVUKT+DadwAbcaB0zA+Uo0jLAdhro4g6VZyUVCIiqWiJsr2
	 NKyJ649ea7bF1c/54SK7brxaZKYhfV0dJrWy/bBKpm3+QosZFXg/Njn1rf5i7H8mQh/M9
	 gYdDPKHnXyEz7iRbj8qZYsi4/Jzti7Y/QDB2M9lisR0+TSPlrz+ZRPIaa01BEGUFrJF5M
	 J4I1K2Inne/25TCe5Ap0CG1zk2p87GS8hqY9DbDsKEqesXn2aVI7VVyNlEk7urIzez9Rp
	 dzmPILx1YK/ABAlTYJTEr6e9L7lYv47fJj0wJ+QO2hAVua5qKAT0vHxp9XNGqJw8kIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hG+PRG+D;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0B9606A32A
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 14:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0B9606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hG+PRG+D
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AM38t381255;
	Wed, 2 Dec 2026 14:12:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=QGXLSR
	hpumibq41x2RRxRFbfvjyOhsfYz4s8B6xCeIs=; b=hG+PRG+DvF/6GPsaCOKbVy
	xFAMMbbKs8sQTYm0U8VrJw5/AFEctTjH704IKaArVLFlP64/RHCUVqUf9VGaqxdC
	WCrJj+tbQSYHzfAjq81THY/i2oUHammHLZ8eJY/IkMZMc2IYEn2nFfAwfC8JaZ33
	jwUpFejO0NWalUnKvoF+V8VWxlx9gqC9+OCJeMYV0smG9gU5ifawjKwUG3yXomVo
	G+5Wg10VexzCa5q7nyBP75rVucezRhSikTK7xj7+DuFS4wV7drpqmlXV8FaLYR3F
	a8GxdW4uywRiuDcOijTG0XNzUBDXzfCvXyaXL7X/DNZ0fFYAJIJVyl1yRdvhQlbQ
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf4276d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:09 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BWaej3858260;
	Wed, 2 Dec 2026 14:12:08 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv3rwh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:08 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2EC4tQ42860852
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 14:12:04 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E897D20040;
	Wed,  2 Dec 2026 14:12:03 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 93AC32004B;
	Wed,  2 Dec 2026 14:12:03 +0000 (GMT)
Received: from a46lp73.lnxne.boe (unknown [9.87.84.240])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 14:12:03 +0000 (GMT)
From: Steffen Eiden <seiden@linux.ibm.com>
Date: Wed, 02 Dec 2026 15:11:41 +0100
Subject: [PATCH 03/12] KVM: arm64: Share timer and smccc code with s390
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
Message-Id: <20261202-smccc-v1-3-48340e2737b6@linux.ibm.com>
References: <20261202-smccc-v1-0-48340e2737b6@linux.ibm.com>
In-Reply-To: <20261202-smccc-v1-0-48340e2737b6@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
        Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Friedrich Welter <fritz@linux.ibm.com>,
        Gautam Gala <ggala@linux.ibm.com>,
        Hariharan Mari <hari55@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Nico Boehr <nrb@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, Paolo Bonzini <pbonzini@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org, Steffen Eiden <seiden@linux.ibm.com>
X-Mailer: b4 0.14.3
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX3ySi9+fU70qj
 Ayk1QY5zfEstbcO9CAkNVbGoGbEZd1iUvwhv48OYYRSpFs3mvXoT+xW0mqkH5kptVp2P9Bf6I5E
 gVCs3zkhjy6F5BkGbYuJv0rS2CMd8IY=
X-Proofpoint-ORIG-GUID: bPefGgzaaKEz2AJy46iRTEWZU577X0xk
X-Proofpoint-GUID: bPefGgzaaKEz2AJy46iRTEWZU577X0xk
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b102739 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=ok6EuN7hVjgshGn-kAMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX8WS5NPtCkVDC
 qC2MCI6DvLkcaKqQlT2Xaxs2Pm6oRbirOzxGuMYe6cVjs1w33YiWBzUQUUrswhjASibOgJ7Tny1
 5JyeKQOFSqr7EfXOvSjb1inf3nEyBNCeb+NkoRWhYuz8XTe2n5obJGVxxwdIgsIHm+ymVzx/QVf
 ZUFuhIy3/tuJxZyE0CsYtUNAbFtLJGOKupmfJUab10u2SsT+Ef3ZvdrrKWOUc7Jo8eB9tEca5Vi
 FYrUkdfCoiI2jHvWPlzu9Lh/VPm0Sc1o+9SPQLDn9EIu0sh1aW2WUw9HIgN8EQLZJuuER8ei5Zd
 dPku0URug3bRd6ivdtUhpGynK+mQ3K9Ahkv0WtpT/ehzUysq2cm1ksos7OC+XdHu969K3Detozb
 vYvUS82v4qkildKxY4WM65/1LGYmsyM91v3dghcrzXrESdLzMKXdWiDVHQJSTGffrkPmhoa62mW
 YbG2QQwGlK8omBnl4ew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020056

Share the whole smccc related files. s390 will use the whole unmodified
infrastructure. Share useful timer related functions. As timers work
differntly on s390 only a subset can be reused. Share functions for
managing SMP guests.

Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
---
 arch/arm64/kvm/arch_timer.c |  8 ++++++++
 arch/arm64/kvm/arm.c        | 15 +++++++++++++++
 arch/arm64/kvm/hypercalls.c |  4 ++++
 arch/arm64/kvm/psci.c       |  3 +++
 arch/arm64/kvm/pvtime.c     |  2 ++
 arch/arm64/kvm/trng.c       |  2 ++
 6 files changed, 34 insertions(+)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 2de8ce48a7a0..626cfa71133a 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -248,6 +248,8 @@ static bool vcpu_has_wfit_active(struct kvm_vcpu *vcpu)
 		vcpu_get_flag(vcpu, IN_WFIT));
 }
 
+#if ARM64_S390_COMMON == 1
+
 static int nr_timers(struct kvm_vcpu *vcpu)
 {
 	if (!vcpu_has_nv(vcpu))
@@ -314,6 +316,8 @@ static u64 kvm_timer_earliest_exp(struct kvm_vcpu *vcpu)
 	return min_delta;
 }
 
+#endif /* ARM64_S390_COMMON == 1 */
+
 static enum hrtimer_restart kvm_bg_timer_expire(struct hrtimer *hrt)
 {
 	struct arch_timer_cpu *timer;
@@ -406,6 +410,8 @@ static bool kvm_timer_pending(struct arch_timer_context *timer_ctx)
 	return cval <= now;
 }
 
+#if ARM64_S390_COMMON == 1
+
 int kvm_cpu_has_pending_timer(struct kvm_vcpu *vcpu)
 {
 	return vcpu_has_wfit_active(vcpu) && wfit_delay_ns(vcpu) == 0;
@@ -451,6 +457,8 @@ void kvm_timer_vcpu_terminate(struct kvm_vcpu *vcpu)
 	soft_timer_cancel(&timer->bg_timer);
 }
 
+#endif /* ARM64_S390_COMMON == 1 */
+
 static void kvm_timer_update_status(struct arch_timer_context *ctx, bool level)
 {
 	/*
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 0d4d4849564c..4b52dfdcec48 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -318,6 +318,7 @@ void kvm_arch_create_vm_debugfs(struct kvm *kvm)
 	kvm_s2_ptdump_create_debugfs(kvm);
 }
 
+#if ARM64_S390_COMMON == 1
 static void kvm_destroy_mpidr_data(struct kvm *kvm)
 {
 	struct kvm_mpidr_data *data;
@@ -334,6 +335,7 @@ static void kvm_destroy_mpidr_data(struct kvm *kvm)
 
 	mutex_unlock(&kvm->arch.config_lock);
 }
+#endif /* ARM64_S390_COMMON == 1 */
 
 /**
  * kvm_arch_destroy_vm - destroy the VM data structure
@@ -865,6 +867,7 @@ void kvm_arch_vcpu_put(struct kvm_vcpu *vcpu)
 	vcpu->cpu = -1;
 }
 
+#if ARM64_S390_COMMON == 1
 static void __kvm_arm_vcpu_power_off(struct kvm_vcpu *vcpu, u32 mp_state)
 {
 	WRITE_ONCE(vcpu->arch.mp_state.mp_state, mp_state);
@@ -912,6 +915,8 @@ bool kvm_pkvm_vcpu_is_powered_off(struct kvm_vcpu *vcpu)
 	return READ_ONCE(vcpu->arch.mp_state.mp_state) == KVM_MP_STATE_UNINITIALIZED;
 }
 
+#endif /* ARM64_S390_COMMON == 1 */
+
 int kvm_arch_vcpu_ioctl_get_mpstate(struct kvm_vcpu *vcpu,
 				    struct kvm_mp_state *mp_state)
 {
@@ -981,6 +986,7 @@ bool kvm_arch_vcpu_in_kernel(struct kvm_vcpu *vcpu)
 	return vcpu_mode_priv(vcpu);
 }
 
+#if ARM64_S390_COMMON == 1
 #ifdef CONFIG_GUEST_PERF_EVENTS
 unsigned long kvm_arch_vcpu_get_ip(struct kvm_vcpu *vcpu)
 {
@@ -1040,6 +1046,8 @@ static void kvm_init_mpidr_data(struct kvm *kvm)
 	mutex_unlock(&kvm->arch.config_lock);
 }
 
+#endif /* ARM64_S390_COMMON == 1 */
+
 /*
  * Handle both the initialisation that is being done when the vcpu is
  * run for the first time, as well as the updates that must be
@@ -1164,6 +1172,7 @@ void kvm_arm_resume_guest(struct kvm *kvm)
 		kvm_resume_vcpu(vcpu);
 }
 
+#if ARM64_S390_COMMON == 1
 static void kvm_vcpu_sleep(struct kvm_vcpu *vcpu)
 {
 	struct rcuwait *wait = kvm_arch_vcpu_get_wait(vcpu);
@@ -1249,6 +1258,7 @@ static int kvm_vcpu_suspend(struct kvm_vcpu *vcpu)
 	 */
 	return 1;
 }
+#endif /* ARM64_S390_COMMON == 1 */
 
 /**
  * check_vcpu_requests - check and handle pending vCPU requests
@@ -1607,6 +1617,7 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 	return ret;
 }
 
+#if ARM64_S390_COMMON == 1
 static int vcpu_interrupt_line(struct kvm_vcpu *vcpu, int number, bool level)
 {
 	int bit_index;
@@ -1641,6 +1652,8 @@ static int vcpu_interrupt_line(struct kvm_vcpu *vcpu, int number, bool level)
 	return 0;
 }
 
+#endif /* ARM64_S390_COMMON == 1 */
+
 int kvm_vm_ioctl_irq_line(struct kvm *kvm, struct kvm_irq_level *irq_level,
 			  bool line_status)
 {
@@ -3157,6 +3170,7 @@ static int __init init_hyp_mode(void)
 	return err;
 }
 
+#if ARM64_S390_COMMON == 1
 struct kvm_vcpu *kvm_mpidr_to_vcpu(struct kvm *kvm, unsigned long mpidr)
 {
 	struct kvm_vcpu *vcpu = NULL;
@@ -3187,6 +3201,7 @@ struct kvm_vcpu *kvm_mpidr_to_vcpu(struct kvm *kvm, unsigned long mpidr)
 	}
 	return NULL;
 }
+#endif /* ARM64_S390_COMMON == 1 */
 
 bool kvm_arch_irqchip_in_kernel(struct kvm *kvm)
 {
diff --git a/arch/arm64/kvm/hypercalls.c b/arch/arm64/kvm/hypercalls.c
index c00b0044ef11..1314e2e11ac1 100644
--- a/arch/arm64/kvm/hypercalls.c
+++ b/arch/arm64/kvm/hypercalls.c
@@ -67,6 +67,8 @@ static void kvm_ptp_get_time(struct kvm_vcpu *vcpu, u64 *val)
 	val[3] = lower_32_bits(cycles);
 }
 
+#if ARM64_S390_COMMON == 1
+
 static bool kvm_smccc_default_allowed(u32 func_id)
 {
 	switch (func_id) {
@@ -691,3 +693,5 @@ int kvm_vm_smccc_set_attr(struct kvm *kvm, struct kvm_device_attr *attr)
 		return -ENXIO;
 	}
 }
+
+#endif /* ARM64_S390_COMMON == 1 */
diff --git a/arch/arm64/kvm/psci.c b/arch/arm64/kvm/psci.c
index b01f8d44033f..582dbf4d6c00 100644
--- a/arch/arm64/kvm/psci.c
+++ b/arch/arm64/kvm/psci.c
@@ -16,6 +16,7 @@
 #include <kvm/arm_psci.h>
 #include <kvm/arm_hypercalls.h>
 
+#if ARM64_S390_COMMON == 1
 /*
  * This is an implementation of the Power State Coordination Interface
  * as described in ARM document number ARM DEN 0022A.
@@ -484,3 +485,5 @@ int kvm_psci_call(struct kvm_vcpu *vcpu)
 		return 1;
 	}
 }
+
+#endif /* ARM64_S390_COMMON == 1 */
diff --git a/arch/arm64/kvm/pvtime.c b/arch/arm64/kvm/pvtime.c
index 053fe831fa54..84e9b1937725 100644
--- a/arch/arm64/kvm/pvtime.c
+++ b/arch/arm64/kvm/pvtime.c
@@ -10,6 +10,7 @@
 
 #include <kvm/arm_hypercalls.h>
 
+#if ARM64_S390_COMMON == 1
 void kvm_update_stolen_time(struct kvm_vcpu *vcpu)
 {
 	struct kvm *kvm = vcpu->kvm;
@@ -131,3 +132,4 @@ int kvm_arm_pvtime_has_attr(struct kvm_vcpu *vcpu,
 	}
 	return -ENXIO;
 }
+#endif /* ARM64_S390_COMMON == 1 */
diff --git a/arch/arm64/kvm/trng.c b/arch/arm64/kvm/trng.c
index 99bdd7103c9c..fbec1329d953 100644
--- a/arch/arm64/kvm/trng.c
+++ b/arch/arm64/kvm/trng.c
@@ -8,6 +8,7 @@
 
 #include <kvm/arm_hypercalls.h>
 
+#if ARM64_S390_COMMON == 1
 #define ARM_SMCCC_TRNG_VERSION_1_0	0x10000UL
 
 /* Those values are deliberately separate from the generic SMCCC definitions. */
@@ -83,3 +84,4 @@ int kvm_trng_call(struct kvm_vcpu *vcpu)
 	smccc_set_retval(vcpu, val, 0, 0, 0);
 	return 1;
 }
+#endif /* ARM64_S390_COMMON == 1 */

-- 
2.56.1

