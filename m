Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220783;
	b=YX3VMAI0rQMc9L6/MmuTCTA/32MxGddHvHZKY9+Uk1Wz6LHR1j+jfg0YegYn1Fm2GVIS
	 QHWXiFOr89O6gn+tdxoDyp/CG3MxHGLXmWHhqb/81ccagvDjy4wwDh2rOVz1iZ/J609pP
	 /WyGUngKso51GlI44hMcTboof5OTcNmjVVIixaH1Hbph0yzCggmHNQZto6Q/BNUul6ZTq
	 dx2gXEummA9yHdAs3eyzflj01dKJfah3BK716+FqVZr2dbPtYvMOU0WmZxXXEi9SevzM/
	 Q81mQW4rfMKCANToMPL69UXyYhkiwE9BBaQRrxrHNpCVT8ey/4DXJnSVNMU1vOZ54Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220783;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7BF4va6N6OL3iGdtI22giW2LUbAGskCHhawFv1pxgIk=;
	b=Q2LvRmHqkjhv8ftCDvDp8chieGD41E7e3cQT6hvGVMxtDM2p1jiIjXKoy3PcqHNe8d3B
	 puzNaBxNWO4pImLycgOKWIDFTFo9wJlAT+B0fiED5Vx0TjVxyexMpv2MM5f0QuvYZa3yn
	 pLM2OvoCVuGq/UBXATZ2qmVuwjLVm0c75jN6qGlFlzqVyXytRVVBi4Z7K0cA1m2Ga23DU
	 UK+uQMq3aFGsNx1yifoCUJU3LLL9YnsOdFwY5ow4gpzdLb2a+hlT01+zVJyib+7q38a28
	 /uepiP1ij5H9LHe+yKgiuz50YicsqMQlZg5i6FKeS/0ncRcV4WbqLuHdMsOYDaKJIRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FBj501mc;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2D7606A680
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 14:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2D7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FBj501mc
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AM4cr197495;
	Wed, 2 Dec 2026 14:12:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=7BF4va
	6N6OL3iGdtI22giW2LUbAGskCHhawFv1pxgIk=; b=FBj501mcUUW+YOzvzBRZPW
	VolgWdwDB0x7eKRZsEbEetdSzSQ55q7og7TF7WRQDrJFlQLvy6RHakPsCjjgGVCA
	MhFN9AE9u4UexrdNqTVmfvbrq5OLMcvZZSIDgPA65astXFpf5PcdiZKkS/GQHZNA
	60Y/ncA1kEl+MRbuDbMABNzfZzmNgUfYPd4ifFFOwqGx8AB3pfoFOp4kBM3RMPzm
	YH2QWjFjyUfe0y+TikEO4+wFz/wx/1BQTS4V0v5H6TqK361q27WPxgjoHJ0u7sjP
	E1g3R0d7KViDg15W0HbuiAFBJ5eY61LTO9CcrU77YmJ/ZFmNwboRdDnxcGZoVv3w
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mckj9k0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:10 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BdgxW2046287;
	Wed, 2 Dec 2026 14:12:09 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsa2t8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:09 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2EC5qV52363528
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 14:12:05 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 49E1A20043;
	Wed,  2 Dec 2026 14:12:05 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E097120040;
	Wed,  2 Dec 2026 14:12:04 +0000 (GMT)
Received: from a46lp73.lnxne.boe (unknown [9.87.84.240])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 14:12:04 +0000 (GMT)
From: Steffen Eiden <seiden@linux.ibm.com>
Date: Wed, 02 Dec 2026 15:11:45 +0100
Subject: [PATCH 07/12] KVM: s390: arm64: Enable full smccc support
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
Message-Id: <20261202-smccc-v1-7-48340e2737b6@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXy3OJB1hb4qZ6
 FilJUedbqwb9bTGSXnwkPWokeAYu5ZGzNWF/LE16Z6WCv6aetZDa76T3dENYQvxJiw5Ur0awWxp
 RkdEKrinGgU4u3P4p1kXvm3WOo+WOjU=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b10273a cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=2Mekx_BvtqhZEcehG_AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX274c9/bqLJ4Y
 0rGcAzxNKQjkviCut4p3OLM49Kv7I5JEzbjA0SUtl7EOiagANP5nsiC+03Y4v9RJAVhi2QU9iOO
 OZ07f1LEsm1BY02XwMN/VmpmWj9sNle6x0VD2zoJsjXiXzKGmCb0xIDGY00gNCehofmptyE7ZOX
 zCb1a/LrJgVd61uA10CbwWnLIHZHnZdA5Xf7edp23XD90cbe2DRqsyOluorUL0LEuSBNPu5la2M
 e2EqmFBPFt0ImURK1itVQqjRfGISKaeGI0PbhtkVSbIf03zaha8araDnAmQCgOrovGdDXQOB4+K
 umCKpwEhh+FIUUe/NCrVMXe1PiFSyG3eYxYc3Gur4X4DShdVDRLN2yKW6/ZLtoJ5wPnDbiesP8f
 R2AS6fJaluqXoY6x38afChLx/bH+XT5otel1GZ6/EXtFtIfLSuUJpUY+eervP0xnDhj87TdUz27
 lEYFnFXUo2xwrSOut1w==
X-Proofpoint-GUID: hIrXdCXbw5tKYcbO9bQ3bE2E7F7ayBom
X-Proofpoint-ORIG-GUID: hIrXdCXbw5tKYcbO9bQ3bE2E7F7ayBom
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020056

Use the shared arm64 code for handling smccc's.
Implement the final plumbing for the host to process these.
Remove the primitive SYSTEM_OFF implementation.

Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
---
 arch/s390/include/asm/kvm_host_arm64.h | 33 +++++++++++++++-
 arch/s390/kvm/Kconfig                  |  1 +
 arch/s390/kvm/arm64/Makefile           |  6 ++-
 arch/s390/kvm/arm64/Makefile.gen       |  6 ++-
 arch/s390/kvm/arm64/arm.c              | 72 +++++++++++++++++++++++++++++++++-
 arch/s390/kvm/arm64/handle_exit.c      | 49 ++++++++---------------
 arch/s390/kvm/arm64/hypercalls.c       | 32 +++++++++++++++
 arch/s390/kvm/arm64/psci.c             | 20 ++++++++++
 arch/s390/kvm/arm64/pvtime.c           | 15 +++++++
 arch/s390/kvm/arm64/reset.c            |  4 ++
 arch/s390/kvm/arm64/trace.h            | 20 ++++++++++
 arch/s390/kvm/arm64/trng.c             | 12 ++++++
 arch/s390/tools/Makefile.arm64h        |  2 +
 13 files changed, 235 insertions(+), 37 deletions(-)

diff --git a/arch/s390/include/asm/kvm_host_arm64.h b/arch/s390/include/asm/kvm_host_arm64.h
index cdaf8c3a0d47..9bde7c56f08a 100644
--- a/arch/s390/include/asm/kvm_host_arm64.h
+++ b/arch/s390/include/asm/kvm_host_arm64.h
@@ -10,10 +10,13 @@
 
 #define vcpu_gp_regs(v)		((v)->arch.sae_block.gpr)
 enum vcpu_sysreg;
+struct kvm_arch;
+static inline bool __vcpu_has_feature(const struct kvm_arch *ka, int feature);
 
 #include <arm64/cputype.h>
 #include <arm64/kvm_host.h>
 #include <arm64/ptrace.h>
+#include <arm64/kvm_hyp.h>
 
 #include <asm/sae.h>
 
@@ -30,15 +33,19 @@ enum {
 
 bool cpus_have_final_cap(unsigned int num);
 
+#include <kvm/arm_arch_timer.h>
+
 #define KVM_HAVE_MMU_RWLOCK
-#define KVM_MAX_VCPUS 1
+/* GICv2 maximum  TODO change with in-kernel gic support*/
+#define KVM_MAX_VCPUS 8
 #define __KVM_HAVE_VCPU_RUN_PID_CHANGE
 
 #define KVM_S390_ARM64_IMPL_FEATURES (			\
 	 BIT(KVM_ARM_VCPU_PTRAUTH_ADDRESS)	|	\
 	 BIT(KVM_ARM_VCPU_PTRAUTH_GENERIC)	|	\
 	 BIT(KVM_ARM_VCPU_SVE)			|	\
-	 BIT(KVM_ARM_VCPU_POWER_OFF)			\
+	 BIT(KVM_ARM_VCPU_POWER_OFF)		|	\
+	 BIT(KVM_ARM_VCPU_PSCI_0_2)			\
 )
 #define KVM_HALT_POLL_NS_DEFAULT 50000
 
@@ -122,6 +129,12 @@ struct kvm_vcpu_arch {
 	struct kvm_s390_mmu_cache *mc;
 
 	void *debugfs_state_data;
+
+	/* Guest PV state */
+	struct {
+		u64 last_steal;
+		gpa_t base;
+	} steal;
 };
 
 struct kvm_vcpu_stat {
@@ -167,6 +180,12 @@ struct kvm_arch {
 	/* Per-VM ID register storage */
 	struct kvm_vm_id_regs id_regs;
 
+	/* Hypercall features firmware registers' descriptor */
+	struct kvm_smccc_features smccc_feat;
+	struct maple_tree smccc_filter;
+	/* Mandated version of PSCI */
+	u32 psci_version;
+
 	struct kvm_mpidr_data *mpidr_data;
 };
 
@@ -398,6 +417,16 @@ static __always_inline u64 *___ctxt_sys_reg(struct kvm_cpu_context *ctxt,
 void vcpu_write_host_sys_reg(struct kvm_vcpu *vcpu, u64 val, int reg);
 u64 vcpu_read_host_sys_reg(const struct kvm_vcpu *vcpu, int reg);
 
+static inline void kvm_arm_pvtime_vcpu_init(struct kvm_vcpu_arch *vcpu_arch)
+{
+	vcpu_arch->steal.base = INVALID_GPA;
+}
+
+static inline bool kvm_arm_is_pvtime_enabled(struct kvm_vcpu_arch *vcpu_arch)
+{
+	return (vcpu_arch->steal.base != INVALID_GPA);
+}
+
 #define kvm_debug_handle_oslar(_v, _val) /* debug not implemented yet*/
 
 #define kvm_vm_has_ran_once(kvm)					\
diff --git a/arch/s390/kvm/Kconfig b/arch/s390/kvm/Kconfig
index e7b525d04c6d..6d0852069f79 100644
--- a/arch/s390/kvm/Kconfig
+++ b/arch/s390/kvm/Kconfig
@@ -29,6 +29,7 @@ config KVM
 	select VIRT_XFER_TO_GUEST_WORK
 	select KVM_MMU_LOCKLESS_AGING
 	select KVM_GENERIC_PRE_FAULT_MEMORY
+	select SCHED_INFO
 	help
 	  Enable support for hosting virtualized, hardware-accelerated
 	  virtual machines via two modules: kvm and kvm_arm64.
diff --git a/arch/s390/kvm/arm64/Makefile b/arch/s390/kvm/arm64/Makefile
index b0f2da6ac482..dc3d991fb4e2 100644
--- a/arch/s390/kvm/arm64/Makefile
+++ b/arch/s390/kvm/arm64/Makefile
@@ -15,13 +15,17 @@ kvm-arm64-local := \
 	feature.o \
 	guest.o \
 	handle_exit.o \
+	hypercalls.o \
 	inject_fault.o \
 	mmio.o \
 	mmu.o \
+	psci.o \
+	pvtime.o \
 	qaaf.o \
 	reset.o \
 	spectre.o \
-	sys_regs.o
+	sys_regs.o \
+	trng.o
 
 kvm-arm64-obj := $(kvm-arm64-local)
 kvm-arm64-obj += $(patsubst %.o,%-arm64.o,$(kvm-y))
diff --git a/arch/s390/kvm/arm64/Makefile.gen b/arch/s390/kvm/arm64/Makefile.gen
index 6c62ac412d57..6faf2e66ac8d 100644
--- a/arch/s390/kvm/arm64/Makefile.gen
+++ b/arch/s390/kvm/arm64/Makefile.gen
@@ -7,8 +7,12 @@
 ARM64_CFILES := \
 	arm.c \
 	guest.c \
+	hypercalls.c \
 	mmio.c \
-	sys_regs.c
+	psci.c \
+	pvtime.c \
+	sys_regs.c \
+	trng.c
 
 quiet_cmd_extract_inc = GEN     $@
       cmd_extract_inc = mkdir -p $(dir $@); \
diff --git a/arch/s390/kvm/arm64/arm.c b/arch/s390/kvm/arm64/arm.c
index 483f29665524..7212ea1fc141 100644
--- a/arch/s390/kvm/arm64/arm.c
+++ b/arch/s390/kvm/arm64/arm.c
@@ -17,6 +17,8 @@
 #include <arm64/sysreg.h>
 #include <arm64/sys_regs.h>
 
+#include <kvm/arm_hypercalls.h>
+
 #include <gmap.h>
 #include <kvm_mmu.h>
 
@@ -44,7 +46,7 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_NR_VCPUS:
 	case KVM_CAP_MAX_VCPUS:
 	case KVM_CAP_MAX_VCPU_ID:
-		ret = KVM_MAX_VCPUS;
+		ret = min(kvm_sae_max_vcpus(), KVM_MAX_VCPUS);
 		break;
 	case KVM_CAP_ARM_VM_IPA_SIZE:
 		ret = get_kvm_ipa_limit();
@@ -53,6 +55,8 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_PRE_FAULT_MEMORY:
 	case KVM_CAP_ONE_REG:
 	case KVM_CAP_MP_STATE:
+	case KVM_CAP_ARM_PSCI:
+	case KVM_CAP_ARM_PSCI_0_2:
 		ret = 1;
 		break;
 	case KVM_CAP_ARM_SVE:
@@ -62,6 +66,9 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_ARM_PTRAUTH_GENERIC:
 		ret = kvm_has_full_ptr_auth();
 		break;
+	case KVM_CAP_STEAL_TIME:
+		ret = kvm_arm_pvtime_supported(kvm);
+		break;
 	default:
 		ret = 0;
 	}
@@ -154,6 +161,8 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 
 	kvm->arch.epd = ptff_qagto(0);
 
+	kvm_arm_init_hypercalls(kvm);
+
 	VM_EVENT(kvm, 3, "vm created with type %lu", type);
 	return 0;
 
@@ -180,6 +189,7 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
 	kvm_destroy_vcpus(kvm);
 	debug_unregister(kvm->arch.dbf);
 	kvm->arch.gmap = gmap_put(kvm->arch.gmap);
+	kvm_arm_teardown_hypercalls(kvm);
 }
 
 u32 get_kvm_ipa_limit(void)
@@ -189,6 +199,9 @@ u32 get_kvm_ipa_limit(void)
 
 int kvm_arch_vcpu_precreate(struct kvm *kvm, unsigned int id)
 {
+	if (id >= kvm->max_vcpus)
+		return -EINVAL;
+
 	return 0;
 }
 
@@ -215,6 +228,8 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
 	sae_block->gpto = vcpu->kvm->arch.epd;
 
 	kvm_destroy_mpidr_data(vcpu->kvm);
+	kvm_arm_pvtime_vcpu_init(&vcpu->arch);
+
 	VM_EVENT(vcpu->kvm, 3,
 		 "create cpu %d at 0x%p, sae block at 0x%p, satellite at 0x%p",
 		 vcpu->vcpu_id, vcpu, &vcpu->arch.sae_block,
@@ -250,6 +265,9 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
 	vcpu->arch.sae_block.gpto = vcpu->kvm->arch.epd;
 
 	vcpu_set_pauth_traps(vcpu);
+
+	if (kvm_arm_is_pvtime_enabled(&vcpu->arch))
+		kvm_make_request(KVM_REQ_RECORD_STEAL, vcpu);
 }
 
 void kvm_arch_vcpu_put(struct kvm_vcpu *vcpu)
@@ -362,6 +380,8 @@ static int check_vcpu_requests(struct kvm_vcpu *vcpu)
 	if (kvm_request_pending(vcpu)) {
 		if (kvm_test_request(KVM_REQ_VM_DEAD, vcpu))
 			return -EIO;
+		if (kvm_check_request(KVM_REQ_SLEEP, vcpu))
+			kvm_vcpu_sleep(vcpu);
 		if (kvm_check_request(KVM_REQ_VCPU_RESET, vcpu))
 			kvm_reset_vcpu(vcpu);
 		/*
@@ -372,6 +392,12 @@ static int check_vcpu_requests(struct kvm_vcpu *vcpu)
 
 		if (kvm_check_request(KVM_REQ_TLB_FLUSH, vcpu))
 			asce_flush_tlb(vcpu->kvm->arch.gmap->asce);
+
+		if (kvm_check_request(KVM_REQ_RECORD_STEAL, vcpu))
+			kvm_update_stolen_time(vcpu);
+
+		if (kvm_check_request(KVM_REQ_SUSPEND, vcpu))
+			return kvm_vcpu_suspend(vcpu);
 	}
 
 	return 1;
@@ -601,6 +627,9 @@ static int kvm_arm_vcpu_set_attr(struct kvm_vcpu *vcpu,
 	int ret;
 
 	switch (attr->group) {
+	case KVM_ARM_VCPU_PVTIME_CTRL:
+		ret = kvm_arm_pvtime_set_attr(vcpu, attr);
+		break;
 	default:
 		ret = -ENXIO;
 		break;
@@ -615,6 +644,9 @@ static int kvm_arm_vcpu_get_attr(struct kvm_vcpu *vcpu,
 	int ret;
 
 	switch (attr->group) {
+	case KVM_ARM_VCPU_PVTIME_CTRL:
+		ret = kvm_arm_pvtime_get_attr(vcpu, attr);
+		break;
 	default:
 		ret = -ENXIO;
 		break;
@@ -629,6 +661,9 @@ static int kvm_arm_vcpu_has_attr(struct kvm_vcpu *vcpu,
 	int ret;
 
 	switch (attr->group) {
+	case KVM_ARM_VCPU_PVTIME_CTRL:
+		ret = kvm_arm_pvtime_has_attr(vcpu, attr);
+		break;
 	default:
 		ret = -ENXIO;
 		break;
@@ -785,9 +820,31 @@ bool kvm_test_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
 		return dat_test_age_gfn(kvm->arch.gmap->asce, range->start, range->end);
 }
 
+static int kvm_vm_has_attr(struct kvm *kvm, struct kvm_device_attr *attr)
+{
+	switch (attr->group) {
+	case KVM_ARM_VM_SMCCC_CTRL:
+		return kvm_vm_smccc_has_attr(kvm, attr);
+	default:
+		return -ENXIO;
+	}
+}
+
+static int kvm_vm_set_attr(struct kvm *kvm, struct kvm_device_attr *attr)
+{
+	switch (attr->group) {
+	case KVM_ARM_VM_SMCCC_CTRL:
+		return kvm_vm_smccc_set_attr(kvm, attr);
+	default:
+		return -ENXIO;
+	}
+}
+
 int kvm_arch_vm_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
 {
 	void __user *argp = (void __user *)arg;
+	struct kvm *kvm = filp->private_data;
+	struct kvm_device_attr attr;
 
 	switch (ioctl) {
 	case KVM_ARM_PREFERRED_TARGET: {
@@ -799,6 +856,19 @@ int kvm_arch_vm_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
 			return -EFAULT;
 
 		return 0;
+	case KVM_HAS_DEVICE_ATTR: {
+		if (copy_from_user(&attr, argp, sizeof(attr)))
+			return -EFAULT;
+
+		return kvm_vm_has_attr(kvm, &attr);
+	}
+	case KVM_SET_DEVICE_ATTR: {
+		if (copy_from_user(&attr, argp, sizeof(attr)))
+			return -EFAULT;
+
+		return kvm_vm_set_attr(kvm, &attr);
+	}
+
 	}
 
 	default:
diff --git a/arch/s390/kvm/arm64/handle_exit.c b/arch/s390/kvm/arm64/handle_exit.c
index 1653163ed6d6..a48c039fbf3f 100644
--- a/arch/s390/kvm/arm64/handle_exit.c
+++ b/arch/s390/kvm/arm64/handle_exit.c
@@ -4,46 +4,18 @@
 
 #include <arm64/esr.h>
 #include <arm64/kvm_emulate.h>
+#include <kvm/arm_hypercalls.h>
 
 #include "handle_exit.h"
 
 typedef int (*exit_handle_fn)(struct kvm_vcpu *);
 
-#define PSCI_0_2_FN_SYSTEM_OFF		0x84000008
-#define PSCI_RET_NOT_SUPPORTED		-1
-#define PSCI_RET_INTERNAL_FAILURE	-6
-/*
- * Temporary smc/hvc handler. Non-compliant implementation (features missing).
- * Implements only system off so that test programs are able to end their execution.
- * Multi-vCPU power state management and KVM_REQ_SLEEP handling are deferred
- * to future SMP series.
- */
-static int kvm_smccc_call_handler(struct kvm_vcpu *vcpu)
-{
-	u32 func_id = vcpu_get_reg(vcpu, 0);
-	u64 val = PSCI_RET_NOT_SUPPORTED;
-	int ret = 1;
-
-	if (func_id == PSCI_0_2_FN_SYSTEM_OFF) {
-		scoped_guard(spinlock, &vcpu->arch.mp_state_lock) {
-			WRITE_ONCE(vcpu->arch.mp_state.mp_state, KVM_MP_STATE_STOPPED);
-		}
-		memset(&vcpu->run->system_event, 0,
-		       sizeof(vcpu->run->system_event));
-		vcpu->run->system_event.type = KVM_SYSTEM_EVENT_SHUTDOWN;
-		vcpu->run->system_event.ndata = 1;
-		vcpu->run->system_event.data[0] = 0;
-		vcpu->run->exit_reason = KVM_EXIT_SYSTEM_EVENT;
-		val = PSCI_RET_INTERNAL_FAILURE;
-		ret = 0;
-	}
-	vcpu_set_reg(vcpu, 0, val);
-
-	return ret;
-}
+#include "trace.h"
 
 static int handle_hvc(struct kvm_vcpu *vcpu)
 {
+	trace_kvm_hvc_arm64(*vcpu_pc(vcpu), vcpu_get_reg(vcpu, 0),
+			    kvm_vcpu_hvc_get_imm(vcpu));
 	vcpu->stat.hvc_exit_stat++;
 	return kvm_smccc_call_handler(vcpu);
 }
@@ -59,8 +31,21 @@ static int kvm_handle_unknown_ec(struct kvm_vcpu *vcpu)
 	return 1;
 }
 
+static int handle_smc(struct kvm_vcpu *vcpu)
+{
+	kvm_incr_pc(vcpu);
+
+	if (kvm_vcpu_hvc_get_imm(vcpu)) {
+		vcpu_set_reg(vcpu, 0, ~0UL);
+		return 1;
+	}
+
+	return kvm_smccc_call_handler(vcpu);
+}
+
 static exit_handle_fn arm_exit_handlers[] = {
 	[0 ... ESR_ELx_EC_MAX]	= kvm_handle_unknown_ec,
+	[ESR_ELx_EC_SMC64]	= handle_smc,
 	[ESR_ELx_EC_HVC64]	= handle_hvc,
 	[ESR_ELx_EC_SYS64]	= kvm_handle_sys_reg,
 	[ESR_ELx_EC_IABT_LOW]	= kvm_handle_guest_abort,
diff --git a/arch/s390/kvm/arm64/hypercalls.c b/arch/s390/kvm/arm64/hypercalls.c
new file mode 100644
index 000000000000..b1ad8ad5e00b
--- /dev/null
+++ b/arch/s390/kvm/arm64/hypercalls.c
@@ -0,0 +1,32 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/arm-smccc.h>
+#include <linux/kvm_host.h>
+
+#include <arm64/kvm_emulate.h>
+#include <arm64/sysreg.h>
+#include <arm64/spectre.h>
+
+#include <kvm/arm_hypercalls.h>
+#include <kvm/arm_psci.h>
+
+#include "trace.h"
+
+/* arm on s390 KVM does not support/need PTP */
+static void kvm_ptp_get_time(struct kvm_vcpu *vcpu, u64 *val) { }
+
+#define KVM_S390_ARM_SMCCC_VENDOR_HYP_FEATURES \
+	GENMASK(KVM_REG_ARM_VENDOR_HYP_BIT_FUNC_FEAT, 0)
+
+#define KVM_ARM_SMCCC_STD_FEATURES				\
+	GENMASK(KVM_REG_ARM_STD_BMAP_BIT_COUNT - 1, 0)
+#define KVM_ARM_SMCCC_STD_HYP_FEATURES				\
+	GENMASK(KVM_REG_ARM_STD_HYP_BMAP_BIT_COUNT - 1, 0)
+#define KVM_ARM_SMCCC_VENDOR_HYP_FEATURES			\
+	KVM_S390_ARM_SMCCC_VENDOR_HYP_FEATURES
+#define KVM_ARM_SMCCC_VENDOR_HYP_FEATURES_2			\
+	GENMASK(KVM_REG_ARM_VENDOR_HYP_BMAP_2_BIT_COUNT - 1, 0)
+
+#define __INCL_GEN_ARM_FILE
+#include "generated/hypercalls.inc"
+#undef __INCL_GEN_ARM_FILE
diff --git a/arch/s390/kvm/arm64/psci.c b/arch/s390/kvm/arm64/psci.c
new file mode 100644
index 000000000000..fae0677cc927
--- /dev/null
+++ b/arch/s390/kvm/arm64/psci.c
@@ -0,0 +1,20 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/arm-smccc.h>
+#include <linux/preempt.h>
+#include <linux/kvm_host.h>
+#include <linux/uaccess.h>
+#include <linux/wait.h>
+
+#include <arm64/kvm_emulate.h>
+#include <arm64/cputype.h>
+#include <arm64/sysreg.h>
+
+#include <kvm/arm_psci.h>
+#include <kvm/arm_hypercalls.h>
+
+#include "trace.h"
+
+#define __INCL_GEN_ARM_FILE
+#include "generated/psci.inc"
+#undef __INCL_GEN_ARM_FILE
diff --git a/arch/s390/kvm/arm64/pvtime.c b/arch/s390/kvm/arm64/pvtime.c
new file mode 100644
index 000000000000..2b9656ea4e35
--- /dev/null
+++ b/arch/s390/kvm/arm64/pvtime.c
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/arm-smccc.h>
+#include <linux/kvm_host.h>
+#include <linux/sched/stat.h>
+
+#include <arm64/pvclock-abi.h>
+#include <arm64/kvm_emulate.h>
+#include <arm64/kvm_mmu.h>
+
+#include <kvm/arm_hypercalls.h>
+
+#define __INCL_GEN_ARM_FILE
+#include "generated/pvtime.inc"
+#undef __INCL_GEN_ARM_FILE
diff --git a/arch/s390/kvm/arm64/reset.c b/arch/s390/kvm/arm64/reset.c
index 2ae363f6821a..163b78f9e21c 100644
--- a/arch/s390/kvm/arm64/reset.c
+++ b/arch/s390/kvm/arm64/reset.c
@@ -110,6 +110,10 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 	vcpu_reset_icc(vcpu);
 
 	if (reset_state.reset) {
+		/* The guest found the shoot yourself in the foot button */
+		if (reset_state.be)
+			kvm_vm_dead(vcpu->kvm);
+
 		*vcpu_pc(vcpu) = reset_state.pc;
 		vcpu_clear_flag(vcpu, PENDING_EXCEPTION);
 		vcpu_clear_flag(vcpu, EXCEPT_MASK);
diff --git a/arch/s390/kvm/arm64/trace.h b/arch/s390/kvm/arm64/trace.h
index 2f0ac8aa7a06..694752842cc4 100644
--- a/arch/s390/kvm/arm64/trace.h
+++ b/arch/s390/kvm/arm64/trace.h
@@ -140,6 +140,26 @@ TRACE_EVENT(kvm_sys_access,
 		  str_write_read(__entry->is_write))
 );
 
+TRACE_EVENT(kvm_hvc_arm64,
+	TP_PROTO(unsigned long vcpu_pc, unsigned long r0, unsigned long imm),
+	TP_ARGS(vcpu_pc, r0, imm),
+
+	TP_STRUCT__entry(
+		__field(unsigned long, vcpu_pc)
+		__field(unsigned long, r0)
+		__field(unsigned long, imm)
+	),
+
+	TP_fast_assign(
+		__entry->vcpu_pc = vcpu_pc;
+		__entry->r0 = r0;
+		__entry->imm = imm;
+	),
+
+	TP_printk("HVC at 0x%016lx (r0: 0x%016lx, imm: 0x%lx)",
+		  __entry->vcpu_pc, __entry->r0, __entry->imm)
+);
+
 #endif /* KVM_ARM64_TRACE_KVM_H */
 
 #undef TRACE_INCLUDE_PATH
diff --git a/arch/s390/kvm/arm64/trng.c b/arch/s390/kvm/arm64/trng.c
new file mode 100644
index 000000000000..ee75e7351a97
--- /dev/null
+++ b/arch/s390/kvm/arm64/trng.c
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/arm-smccc.h>
+#include <linux/kvm_host.h>
+
+#include <arm64/kvm_emulate.h>
+
+#include <kvm/arm_hypercalls.h>
+
+#define __INCL_GEN_ARM_FILE
+#include "generated/trng.inc"
+#undef __INCL_GEN_ARM_FILE
diff --git a/arch/s390/tools/Makefile.arm64h b/arch/s390/tools/Makefile.arm64h
index 9761b0bfcfbd..b7b751f71b23 100644
--- a/arch/s390/tools/Makefile.arm64h
+++ b/arch/s390/tools/Makefile.arm64h
@@ -23,7 +23,9 @@ ARM64_SHARED_HEADERS := \
 	kvm_arm.h \
 	kvm_emulate-gen.h \
 	kvm_host.h \
+	kvm_mmu.h \
 	ptrace-gen.h \
+	pvclock-abi.h \
 	sysreg-gen.h \
 	spectre.h \
 	kvm:sys_regs-gen.h \

-- 
2.56.1

