Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220778;
	b=GorhMuebgLiAN3qv65Lkk5QJlAo0KmHjMeVZMmyyDDZfEvyrcmXA90JTKbf8UI9UVkEd
	 KnVcdcA8z7fd1zrOztL3eOswzBYLJSF67KS++1gdLQjgIlwc1vLj2QFQ817jOg5jyzAcF
	 sSVyowZHHyEFCHLbYv5uvvYvQu3pZKUTplvaXqbxGqLlEhJdvSke/6E+jK3yb4c+jyiAH
	 c5Etua0PXxnJTITlA+yD3efE3eBhmFU4crBaHlIExQRsxEAnUB4rUc8ccPHTMY7SN4ERz
	 ZhvYyrz0GHpsIh5v58aWLZiGD8XUy6X26rOLClLUGHiwi49AmZSoe153XTIHjYbEtwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NNGFxP5um5XrlCAQgQ0BI169rXg2l1+1sydwEe92W9Y=;
	b=ej3oCho75jw4jXtSrDOOGX6ywj2YPqlemwsiiz69jJ0lX5Ru7AiTWpbx9nD2xVSrVB7t
	 EWjFm9ic0zsB5RAI9zy8bqviistwJYJm47LQAfN3pZZK9oQYTWtIAUHMYWz770oWK7oNd
	 sRXim21yvKrtjHi6kfN8+zY/l4nWW+/3iokZBPMpry+M0lFHppIZB+wwDMVchh8x1xwp2
	 eZ02+IwyzHhiB9+OIF9jsZvl4+mjb95UwldelFtPMMOgaVUG6N2MHlL9V29Ef1ldmscXE
	 LyjKZhzMUx4cz/qb/AMaHD91Dj+dBTHNfQQRReDRSM1pmCRXneKg75VG2J498EA+1hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OqNHb5uw;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F094B60A2602
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 14:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F094B60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OqNHb5uw
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AM34A237459;
	Wed, 2 Dec 2026 14:12:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=NNGFxP
	5um5XrlCAQgQ0BI169rXg2l1+1sydwEe92W9Y=; b=OqNHb5uwGXNVEZMniUr0LD
	ii0SpmxgJVseY/YZ7XnQGqAcP0X5ggrGCtwi4ZV0oxuAWCsV6PrRFuYgLctwdeNt
	CoMdJvFzYXdOD2JZTLWznFpMpXXzMfymd0d6DxYRd3mBlWxYdiqGlhAkUTZ/pWsK
	8+NgSdKSihGEGqr/v1oT+g4Oa126xZEf+vB1Jk1h5K0Hkk105bLRmHXVic9h5vDy
	J9JGtkTgsLV7+0+ULmyqJ0h39BMdV8POxXhz8OPz9374lDitdN8R0TqrPST921Be
	BkW3au2JiPF2Fg5SoKKgeByQPbGVCrSGJXHr8clwJmDCbQ8rKB/AV2lHI2zmNo1w
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp624t1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:12 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BWV4A4173543;
	Wed, 2 Dec 2026 14:12:11 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5fwh9q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:10 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2EC7md47055264
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 14:12:07 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EF2D020040;
	Wed,  2 Dec 2026 14:12:06 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9A4AE2004D;
	Wed,  2 Dec 2026 14:12:06 +0000 (GMT)
Received: from a46lp73.lnxne.boe (unknown [9.87.84.240])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 14:12:06 +0000 (GMT)
From: Steffen Eiden <seiden@linux.ibm.com>
Date: Wed, 02 Dec 2026 15:11:50 +0100
Subject: [PATCH 12/12] KVM: s390: arm64: Add IRQ line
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
Message-Id: <20261202-smccc-v1-12-48340e2737b6@linux.ibm.com>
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
X-Proofpoint-GUID: Oad9MadolgTQtnpuKwWPLde9Bn31YOxg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX5C1SgoIWfMDU
 Tc4YwHNX15IjKTAJXe5i/xiXD3tCiI67DRkzoaHXbACqCS724p36ZMuTpeDkqeeWPFvbMbuCw12
 6zg1y2wW8IqBp8fltjDx48HTX3Ztoxo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX6lZhFQQLDoaj
 YD/jEhosUV367qo++A0Uf4hpAPC8lIEbqjrGiJp256f163CwbHzYiqrvsYMN+VMt+EIJiTFqO2m
 aNJtJGM3Bzty77THmkavgi3FhmG/kAxrxsq4Fs4Rn0YSHsNGICaZSTcrWnDcaZXzFcJCYzTKRrg
 B2YDaZbQHB2qoVu0IMRpnFDEjEJEYei+ilNYO84sfw20Hh3GM1tFSC+hV6ex8w5nJ9cc5XYMhyF
 2pu7nU1dx0AOC8gIFRAsFgb/TpvLbxJ0PFGTeej63dmOvGzfJvqSdyo/T8wiUs29yXrOL0P1j3T
 vrhEFH3ZqijUz6FwlFgRtmSaxPTCAj0SVq8y2/XpPjhX0w154QUu1tS5X5atIEJNl6HmkO7zE7y
 oDgUromQPZXz8qUA7O3Uy9Tl2p5F6MCd0LIfgD+r2wam0BT+LuOCbW+6j8TnKyU/uVVTX+9F04M
 l3XoUjQz3tKTEH2IsTQ==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b10273c cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=aV0gADxxeNA0_9RiaBQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Oad9MadolgTQtnpuKwWPLde9Bn31YOxg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020056

From: Andreas Grapentin <gra@linux.ibm.com>

As all relevant helper and CPU management functions are in place and
behave correctly it is time to add support for non-kernel IRQ handling.
Implement the IRQ line for the !irqchip_in_kernel case.

With that arm on s390 is able to run full Linux arm64 guests using the
user irq chip.

Co-developed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
---
 arch/s390/include/arm64/kvm_emulate.h  |  1 +
 arch/s390/include/asm/kvm_host_arm64.h |  1 +
 arch/s390/kvm/arm64/arm.c              | 49 +++++++++++++++++++++++++++++++---
 arch/s390/kvm/arm64/reset.c            |  6 +++--
 arch/s390/kvm/arm64/trace.h            | 25 +++++++++++++++++
 5 files changed, 77 insertions(+), 5 deletions(-)

diff --git a/arch/s390/include/arm64/kvm_emulate.h b/arch/s390/include/arm64/kvm_emulate.h
index bb2ddfe22b95..4b6aae2d6e67 100644
--- a/arch/s390/include/arm64/kvm_emulate.h
+++ b/arch/s390/include/arm64/kvm_emulate.h
@@ -125,6 +125,7 @@ static inline void kvm_reset_fpsimd(struct kvm_vcpu *vcpu)
 	vcpu->arch.sae_block.fpcr = 0;
 }
 
+void vcpu_reset_hcr(struct kvm_vcpu *vcpu);
 void vcpu_reset_hcrx(struct kvm_vcpu *vcpu);
 
 static inline bool is_hyp_ctxt(const struct kvm_vcpu *vcpu)
diff --git a/arch/s390/include/asm/kvm_host_arm64.h b/arch/s390/include/asm/kvm_host_arm64.h
index 8367d34990a9..08dd08e58f33 100644
--- a/arch/s390/include/asm/kvm_host_arm64.h
+++ b/arch/s390/include/asm/kvm_host_arm64.h
@@ -39,6 +39,7 @@ bool cpus_have_final_cap(unsigned int num);
 /* GICv2 maximum  TODO change with in-kernel gic support*/
 #define KVM_MAX_VCPUS 8
 #define __KVM_HAVE_VCPU_RUN_PID_CHANGE
+#define __KVM_HAVE_IRQ_LINE
 
 #define KVM_S390_ARM64_IMPL_FEATURES (			\
 	 BIT(KVM_ARM_VCPU_PTRAUTH_ADDRESS)	|	\
diff --git a/arch/s390/kvm/arm64/arm.c b/arch/s390/kvm/arm64/arm.c
index 7964848f37dd..0a736ff85a77 100644
--- a/arch/s390/kvm/arm64/arm.c
+++ b/arch/s390/kvm/arm64/arm.c
@@ -59,6 +59,7 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_MP_STATE:
 	case KVM_CAP_ARM_PSCI:
 	case KVM_CAP_ARM_PSCI_0_2:
+	case KVM_CAP_ARM_USER_IRQ:
 		ret = 1;
 		break;
 	case KVM_CAP_ARM_SVE:
@@ -319,7 +320,12 @@ int kvm_arch_vcpu_ioctl_set_mpstate(struct kvm_vcpu *vcpu,
 
 int kvm_arch_vcpu_runnable(struct kvm_vcpu *vcpu)
 {
-	return 0;
+	int irq_lines = vcpu->arch.hcr_el2 & (HCR_EL2_VI | HCR_EL2_VF | HCR_EL2_VSE);
+
+	irq_lines |= (!irqchip_in_kernel(vcpu->kvm) &&
+		      kvm_timer_should_notify_user(vcpu));
+
+	return irq_lines && vcpu_can_run(vcpu);
 }
 
 static unsigned long system_supported_vcpu_features(struct kvm_vcpu *vcpu)
@@ -475,6 +481,13 @@ static int kvm_arch_vcpu_ioctl_vcpu_init(struct kvm_vcpu *vcpu,
 	if (ret)
 		return ret;
 
+	/*
+	 * Only KVM_ARM_VCPU_INIT ioctl rebuilds hcr_el2. The PSCI CPU_ON
+	 * reset must preserve it so that the interrupt lines asserted via
+	 * KVM_IRQ_LINE (VI/VF/VSE) survive.
+	 */
+	vcpu_reset_hcr(vcpu);
+
 	scoped_guard(spinlock, &vcpu->arch.mp_state_lock) {
 		if (power_off)
 			__kvm_arm_vcpu_power_off(vcpu, KVM_MP_STATE_STOPPED);
@@ -488,8 +501,38 @@ static int kvm_arch_vcpu_ioctl_vcpu_init(struct kvm_vcpu *vcpu,
 int kvm_vm_ioctl_irq_line(struct kvm *kvm, struct kvm_irq_level *irq_level,
 			  bool line_status)
 {
-	/* stub for now*/
-	return -EINVAL;
+	u32 irq = irq_level->irq;
+	unsigned int irq_type, vcpu_id, irq_num;
+	struct kvm_vcpu *vcpu = NULL;
+	bool level = irq_level->level;
+
+	irq_type = (irq >> KVM_ARM_IRQ_TYPE_SHIFT) & KVM_ARM_IRQ_TYPE_MASK;
+	vcpu_id = (irq >> KVM_ARM_IRQ_VCPU_SHIFT) & KVM_ARM_IRQ_VCPU_MASK;
+	vcpu_id += ((irq >> KVM_ARM_IRQ_VCPU2_SHIFT) & KVM_ARM_IRQ_VCPU2_MASK) * (KVM_ARM_IRQ_VCPU_MASK + 1);
+	irq_num = (irq >> KVM_ARM_IRQ_NUM_SHIFT) & KVM_ARM_IRQ_NUM_MASK;
+
+	trace_kvm_irq_line(irq_type, vcpu_id, irq_num, irq_level->level);
+
+	switch (irq_type) {
+	case KVM_ARM_IRQ_TYPE_CPU:
+		if (irqchip_in_kernel(kvm))
+			return -ENXIO;
+
+		vcpu = kvm_get_vcpu_by_id(kvm, vcpu_id);
+		if (!vcpu)
+			return -EINVAL;
+
+		if (irq_num > KVM_ARM_IRQ_CPU_FIQ)
+			return -EINVAL;
+
+		return vcpu_interrupt_line(vcpu, irq_num, level);
+	/* no in kernel gic */
+	case KVM_ARM_IRQ_TYPE_PPI:
+	case KVM_ARM_IRQ_TYPE_SPI:
+		return -ENXIO;
+	default:
+		return -EINVAL;
+	}
 }
 
 static noinstr void arm_vcpu_enter_exit(phys_addr_t sae_block)
diff --git a/arch/s390/kvm/arm64/reset.c b/arch/s390/kvm/arm64/reset.c
index feec5009d2cb..891fe4b4fc16 100644
--- a/arch/s390/kvm/arm64/reset.c
+++ b/arch/s390/kvm/arm64/reset.c
@@ -23,7 +23,7 @@ bool kvm_arm_vcpu_is_finalized(struct kvm_vcpu *vcpu)
 	return true;
 }
 
-static inline void vcpu_reset_hcr(struct kvm_vcpu *vcpu)
+void vcpu_reset_hcr(struct kvm_vcpu *vcpu)
 {
 	vcpu->arch.hcr_el2 = HCR_EL2_E2H | HCR_EL2_RW | HCR_EL2_AMO |
 			     HCR_EL2_IMO | HCR_EL2_FMO | HCR_EL2_PTW;
@@ -105,12 +105,14 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 	kvm_timer_vcpu_reset(vcpu);
 
 	/* Reset special registers */
-	vcpu_reset_hcr(vcpu);
 	vcpu_reset_hcrx(vcpu);
 	vcpu_reset_cptr(vcpu);
 	vcpu_reset_cnthctl(vcpu);
 	vcpu_reset_icc(vcpu);
 
+	/* Discard a pending SError */
+	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+
 	if (reset_state.reset) {
 		/* The guest found the shoot yourself in the foot button */
 		if (reset_state.be)
diff --git a/arch/s390/kvm/arm64/trace.h b/arch/s390/kvm/arm64/trace.h
index 694752842cc4..ab69e66aaa7b 100644
--- a/arch/s390/kvm/arm64/trace.h
+++ b/arch/s390/kvm/arm64/trace.h
@@ -43,6 +43,31 @@ TRACE_EVENT(kvm_exit,
 		  __entry->vcpu_pc)
 );
 
+TRACE_EVENT(kvm_irq_line,
+	TP_PROTO(unsigned int type, int vcpu_idx, int irq_num, int level),
+	TP_ARGS(type, vcpu_idx, irq_num, level),
+
+	TP_STRUCT__entry(
+		__field(	unsigned int,	type		)
+		__field(	int,		vcpu_idx	)
+		__field(	int,		irq_num		)
+		__field(	int,		level		)
+	),
+
+	TP_fast_assign(
+		__entry->type		= type;
+		__entry->vcpu_idx	= vcpu_idx;
+		__entry->irq_num	= irq_num;
+		__entry->level		= level;
+	),
+
+	TP_printk("Inject %s interrupt (%d), vcpu->idx: %d, num: %d, level: %d",
+		  (__entry->type == KVM_ARM_IRQ_TYPE_CPU) ? "CPU" :
+		  (__entry->type == KVM_ARM_IRQ_TYPE_PPI) ? "VGIC PPI" :
+		  (__entry->type == KVM_ARM_IRQ_TYPE_SPI) ? "VGIC SPI" : "UNKNOWN",
+		  __entry->type, __entry->vcpu_idx, __entry->irq_num, __entry->level)
+);
+
 TRACE_EVENT(kvm_mmio_nisv,
 	TP_PROTO(unsigned long vcpu_pc, unsigned long esr,
 		 unsigned long far, unsigned long ipa),

-- 
2.56.1

