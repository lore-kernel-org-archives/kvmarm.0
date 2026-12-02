Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220775;
	b=L1ie+yg+XO9PsRw+ooF0JHoJZbbQZgfQfJnwOllIfGZ82/ZkmwIucE1ZiB61uODR97GO
	 1g1ybRFeCEIkhlGNFUFxtuQZo1hYCcL5JbpwSr25aOQ+OM+YYOiNNcxElhTbj/TuhoPRW
	 rhezbTqgasa++QaKbOVXlj/rutZzJ+jOnOQItzeRcGAFgDwD1I/K1SCU5wmMRzn2Ga9/4
	 kqYwB93279VkCLXreIJkshJ1RmHy2lvBPFpJbDKnjUllaIHunni7NGUpPyOM3sxy0s+yl
	 dHw0ncZyg6BQRGDbkqwFlf6xe3yyKYoez96VdyfUEvVskYgcbVqT0RLc+8YRw0aFDrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3dlSfydqzQt4vkCF3oYBnT7DcjCOe0bHbUt6gdigVb0=;
	b=puDAW/gax+vBPEqgfSbcXPAWPwABuVEqkes2O1vMN2KvOEBYFbBRqGPDya90o6eyCOrf
	 /wYxPf2KFkGMJpf40kLRl7alcX/OdSKrHHs6nFZjMHTKw6JBcVrgcVCkgKWPC5eRgHpHp
	 8hW6SPT2Rn2P6xcGaKIliFDhS36iRzuBiVGcQF4oP7tQv819w49nGDpPwIs1Jvwzs5Ugq
	 yZaFkMooykCyELz8fkepevwm+b/omu1oCPh1Jxp9FxkPV0Qphlo9wqtGwHW7QlfkzsuMh
	 pC3VEepcUl4xVwGE3WnyzrH6zh8Fhb58Q3oumSU6jvjsmQoen1Gtd6nKgE0iQRRZ8og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dA8mm6D9;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2898E606A330
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 14:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2898E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dA8mm6D9
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AM3Hg381312;
	Wed, 2 Dec 2026 14:12:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=3dlSfy
	dqzQt4vkCF3oYBnT7DcjCOe0bHbUt6gdigVb0=; b=dA8mm6D9RYCBPKbZC1QE7F
	7EY0VttkkESxtK+NDi7Scm8xkbGA/x+mpQ1+vbZrexrN/rKovlDPw2taap+sE9Kp
	K3bbXmGtwDl2RayyjoXSIvjo9w2sNbNaabeEyLjWAevWnXmKT+6zhRwL5nKytNtB
	g2ponQlLJ2DM+WKmTVhfH7WPuUnuDQIbUb1p+A1VFSdDljoFY+l9HpOc0QP3UHqd
	cfZibh3zCExN4xlzKfc/ZVB08rhECBO9eFdmMwKWQE17OCVcTirxXcsu+dM4t0hL
	hz6B455sLAjahZyM7mALN9sgIezvy813DymJeTW4tfWzy/BOCBfqtQDTcxPnmTrA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf4276j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:10 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BVOIe1627095;
	Wed, 2 Dec 2026 14:12:10 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq4a26-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:09 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2EC6ZC44499298
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 14:12:06 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4C6122004E;
	Wed,  2 Dec 2026 14:12:06 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F27BC2004B;
	Wed,  2 Dec 2026 14:12:05 +0000 (GMT)
Received: from a46lp73.lnxne.boe (unknown [9.87.84.240])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 14:12:05 +0000 (GMT)
From: Steffen Eiden <seiden@linux.ibm.com>
Date: Wed, 02 Dec 2026 15:11:48 +0100
Subject: [PATCH 10/12] KVM: s390: arm64: Integrate guest timer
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
Message-Id: <20261202-smccc-v1-10-48340e2737b6@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX3Om4dhqm6Elz
 4iUPg49JWIt5M38Iv/UGM0Ysee/AK4Ec5NaK4b5P0/mwqISNhR9clsCQDGYcmTLOuTiSRx+8goO
 Q+OLuRh/kGN6Am4/eh8nuhqCsgRZF6M=
X-Proofpoint-ORIG-GUID: 0-Uvs-eLiBCiiab-yJHZj0wzwfKjEeVf
X-Proofpoint-GUID: 0-Uvs-eLiBCiiab-yJHZj0wzwfKjEeVf
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b10273a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=f6jBBamshCU0X8ZJ8ZgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX19cRnna4nYYd
 WR797r6jVOPkxkLc9k9VHP3aEmFeh3LBKHGbg2FUjTAUqMGGY2L5HKeKxAHi6v1FLzYMv45+iXK
 YOzQtVmByIWQTahszG5FZ28ONGRz9ZFnWfnf4lpuiGzWvx03lFlHBt9dYJkEmliD4mKOB7zT6jd
 nNGsExw3tbajUDSDyKcnBG+0rVk1TZ91zldyw0hgWZJ9c4ecFBXOHK4KVzdWJC2i70vxk7BOrSy
 niFyGjLgu1OenysWQy9fmtRWNWEtDcB2GSVhLLPzJ8TnwJvtwDyGH4rXxo7S62+EAL3CiEsFjw8
 5o9IGMTj87D0eTlU8FlOx8dsFD40DpGMpDvUvT29aB118gpDDG3E9U1uqWhcIS8pDcyyPF1N+dg
 e/d2yT0i1L0jI2nQoU2UqnvlTr7f7CTNcaeVxEmzKJm4yjlLejUamB5ey7LJxjaBbFus3qBwV48
 W7m2YMEJpPpyowLYEVA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020056

Hook the timer into the vCPU lifecycle and, on vCPU reset, disable and
unmask both timers.

Co-developed-by: Gautam Gala <ggala@linux.ibm.com>
Signed-off-by: Gautam Gala <ggala@linux.ibm.com>
Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
---
 arch/s390/kvm/arm64/arch_timer.c  |  2 ++
 arch/s390/kvm/arm64/arm.c         | 35 +++++++++++++++++++++++++++++++++--
 arch/s390/kvm/arm64/handle_exit.c |  2 ++
 arch/s390/kvm/arm64/reset.c       |  1 +
 4 files changed, 38 insertions(+), 2 deletions(-)

diff --git a/arch/s390/kvm/arm64/arch_timer.c b/arch/s390/kvm/arm64/arch_timer.c
index f5b486afc2ad..f30e6bab3f0c 100644
--- a/arch/s390/kvm/arm64/arch_timer.c
+++ b/arch/s390/kvm/arm64/arch_timer.c
@@ -173,6 +173,8 @@ void kvm_timer_vcpu_load(struct kvm_vcpu *vcpu)
 
 	kvm_timer_unblocking(vcpu);
 
+	vcpu->arch.sae_block.gpto = vcpu->kvm->arch.epd;
+
 	for (int timerid = 0; timerid < nr_timers(vcpu); timerid++) {
 		ctxt = vcpu_get_timer(vcpu, timerid);
 		ctxt->loaded = true;
diff --git a/arch/s390/kvm/arm64/arm.c b/arch/s390/kvm/arm64/arm.c
index cbc760043a45..7964848f37dd 100644
--- a/arch/s390/kvm/arm64/arm.c
+++ b/arch/s390/kvm/arm64/arm.c
@@ -27,6 +27,8 @@
 #include "handle_exit.h"
 #include "qaaf.h"
 
+#include <kvm/arm_arch_timer.h>
+
 #define CREATE_TRACE_POINTS
 #include "trace.h"
 
@@ -215,6 +217,8 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
 	/* Force users to call KVM_ARM_VCPU_INIT */
 	vcpu_clear_flag(vcpu, VCPU_INITIALIZED);
 
+	kvm_timer_vcpu_init(vcpu);
+
 	vcpu->arch.mc = kvm_s390_new_mmu_cache();
 	if (!vcpu->arch.mc)
 		return -ENOMEM;
@@ -244,6 +248,7 @@ void kvm_arch_vcpu_postcreate(struct kvm_vcpu *vcpu)
 void kvm_arch_vcpu_destroy(struct kvm_vcpu *vcpu)
 {
 	kfree(vcpu->arch.ccsidr);
+	kvm_timer_vcpu_terminate(vcpu);
 	kvm_s390_free_mmu_cache(vcpu->arch.mc);
 
 	VCPU_EVENT(vcpu, 3, "%s", "free cpu");
@@ -263,6 +268,7 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
 	lasrm(&vcpu->arch.save_area);
 
 	vcpu->arch.sae_block.gpto = vcpu->kvm->arch.epd;
+	kvm_timer_vcpu_load(vcpu);
 
 	vcpu_set_pauth_traps(vcpu);
 
@@ -272,6 +278,8 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
 
 void kvm_arch_vcpu_put(struct kvm_vcpu *vcpu)
 {
+	kvm_timer_vcpu_put(vcpu);
+
 	stiasrm(&vcpu->arch.save_area);
 
 	vcpu->cpu = -1;
@@ -525,6 +533,26 @@ static void kvm_arm_save_shadowed_regs(struct kvm_vcpu *vcpu)
 	vcpu->arch.ctxt.cntv_cval_el0 = _vcpu_read_sys_reg(vcpu, SYS_CNTV_CVAL_EL0);
 }
 
+/*
+ * kvm_vcpu_exit_request - returns true if the VCPU should *not* enter the guest
+ * @vcpu:	The VCPU pointer
+ * @ret:	Exit reason to be propagated to userspace
+ *
+ */
+static bool kvm_vcpu_exit_request(struct kvm_vcpu *vcpu, int *ret)
+{
+	if (unlikely(!irqchip_in_kernel(vcpu->kvm))) {
+		if (unlikely(kvm_timer_update_run(vcpu))) {
+			*ret = -EINTR;
+			vcpu->run->exit_reason = KVM_EXIT_INTR;
+			return true;
+		}
+	}
+
+	return kvm_request_pending(vcpu) ||
+	       xfer_to_guest_mode_work_pending();
+}
+
 /** kvm_arch_vcpu_ioctl_run() - run arm64 vCPU
  *
  * Execute arm64 guest instructions using SAE.
@@ -584,8 +612,7 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		 */
 		smp_store_mb(vcpu->mode, IN_GUEST_MODE);
 
-		if (ret <= 0 || kvm_request_pending(vcpu) ||
-		    xfer_to_guest_mode_work_pending()) {
+		if (ret <= 0 || kvm_vcpu_exit_request(vcpu, &ret)) {
 			vcpu->mode = OUTSIDE_GUEST_MODE;
 			local_irq_enable();
 			continue;
@@ -608,6 +635,10 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		ret = handle_exit(vcpu);
 	}
 
+	/* Tell userspace about in-kernel device output levels */
+	if (!irqchip_in_kernel(vcpu->kvm))
+		kvm_timer_update_run(vcpu);
+
 	kvm_sigset_deactivate(vcpu);
 out:
 	if (unlikely(vcpu_get_flag(vcpu, PENDING_EXCEPTION) ||
diff --git a/arch/s390/kvm/arm64/handle_exit.c b/arch/s390/kvm/arm64/handle_exit.c
index a48c039fbf3f..551cf6fc3afe 100644
--- a/arch/s390/kvm/arm64/handle_exit.c
+++ b/arch/s390/kvm/arm64/handle_exit.c
@@ -97,6 +97,8 @@ int handle_exit(struct kvm_vcpu *vcpu)
 	case SAE_ICPTR_SYNCHRONOUS_EXCEPTION:
 		ret = handle_trap_exceptions(vcpu);
 		break;
+	case SAE_ICPTR_TIMER:
+		break;
 	default:
 		vcpu->run->exit_reason = KVM_EXIT_FAIL_ENTRY;
 		ret = 0;
diff --git a/arch/s390/kvm/arm64/reset.c b/arch/s390/kvm/arm64/reset.c
index 163b78f9e21c..391f6e5e49b7 100644
--- a/arch/s390/kvm/arm64/reset.c
+++ b/arch/s390/kvm/arm64/reset.c
@@ -101,6 +101,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	kvm_reset_vcpu_core(vcpu);
 	kvm_reset_sys_regs(vcpu);
+	kvm_timer_vcpu_reset(vcpu);
 
 	/* Reset special registers */
 	vcpu_reset_hcr(vcpu);

-- 
2.56.1

