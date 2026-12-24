Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099743;
	b=t5pYe7PAh5G21Mkb19tBa1x3/iIm+xGBlj0k391OVU42227WSW525jmE+/3uJXiHi/fr
	 rXvB6jw8SW7woifya2WN4h3fNMtpheOak0m9cabh+xMmqoHXymt5olmfr51mp1rQ6u6Ha
	 eOLZR6RfnzrLNqlXDsSVQvDynCYbNYwNEo/SS260lfy4nk/wM1SnEd2beS/rBOhN2MxDT
	 tST5IjHhu78v92phaEeOj2R2u5PgMtTSLH0E6YAxFTtckrxE1BX2gbCCgi0tQe0jBHBth
	 Gu0G6a4GzPhRvBZ46Y25i9GqtRrN4/IvMaX1O6LewmT3FOhyBN+z4K1f8Xk+zr75fCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099743;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YlU4CDD4qDwy1WrDxuZi3185mht/muEJMRslsRgsN4E=;
	b=QHde11RQqXxWSpWldspE1hoak7s3mHZ1kWZiw7Oihob0K41fVSh74Nlq4/aIZJ6gAfCf
	 vX12GqLrz4WWTSAvCLVsoCvB4HOHJqH8B0IlKh5XJ2F6nJHXlOBNA8p4By2+gZjM/Rtyo
	 47FuU0PXM2FpbOON+8QDRE52jDoio1ehrkFtwHVKUEv0A2cwSHoNJsusRPW6iFiMYJb3Q
	 a6mxJPgPav5hI/KOWHWELdeFfcbfzjgR++2ehUS/ifzH1A2a8PtJrUGwrHuvG1DqYPycj
	 cPMKBB+U6868jcNFppH28+c40PXB5nI+5P5hWYENX4vBijuCRXf+W0PcStl3Qe3qhOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="f/S+TDfB";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB1BC606A321
	for <kvmarm@lists.linux.dev>; Thu, 24 Dec 2026 08:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB1BC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=f/S+TDfB
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6E2C81476;
	Thu, 24 Dec 2026 00:08:59 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.197.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 75EAB3F85F;
	Thu, 24 Dec 2026 00:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798099742; bh=k9kioY5UKk8lwdeedsuhxmPuvTgGnWrqpXc/8ExzjWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=f/S+TDfBlCm2e/iAPZnnkBXUxW//wuMIccuklyGoct9DDQx+p/OUV2/vspCa3M6fW
	 RkX1hSbQzsOF3uP6E+JWs1PXz0fGFxsz8o3jLLYTPXyidwPJ2Z9BgmwZEefp95UC6R
	 FMQQEXBYViJboQ4tyTGXA/qkZ/BfBM9fk7c331R0=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] KVM: selftests: arm64: Test nested GICv3 ELRSR/EISR/MISR emulation
Date: Thu, 24 Dec 2026 08:08:32 +0000
Message-Id: <20261224080832.2582690-3-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224080832.2582690-1-justin.he@arm.com>
References: <20261224080832.2582690-1-justin.he@arm.com>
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

Test how KVM reports invalid LRs with a pending EOI. They must appear
in ICH_EISR_EL2 and stay out of ICH_ELRSR_EL2 without counting as
valid interrupts for underflow.

Give each LR a distinct vINTID. Configure 576 interrupts so that LR
bit 41 can also be tested as pINTID[9] when HW is set.

Signed-off-by: Jia He <justin.he@arm.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/arm64/vgic_v3_nested_mi.c   | 252 ++++++++++++++++++
 2 files changed, 253 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c..194c31363cc9 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -198,6 +198,7 @@ TEST_GEN_PROGS_arm64 += arm64/vgic_init
 TEST_GEN_PROGS_arm64 += arm64/vgic_irq
 TEST_GEN_PROGS_arm64 += arm64/vgic_its_save
 TEST_GEN_PROGS_arm64 += arm64/vgic_lpi_stress
+TEST_GEN_PROGS_arm64 += arm64/vgic_v3_nested_mi
 TEST_GEN_PROGS_arm64 += arm64/vgic_v5
 TEST_GEN_PROGS_arm64 += arm64/vpmu_counter_access
 TEST_GEN_PROGS_arm64 += arm64/no-vgic
diff --git a/tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c b/tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c
new file mode 100644
index 000000000000..fa1dea8018d2
--- /dev/null
+++ b/tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c
@@ -0,0 +1,252 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Check nested GICv3 list register and maintenance interrupt status. */
+#include "kvm_util.h"
+#include "gic.h"
+#include "processor.h"
+#include "test_util.h"
+#include "ucall.h"
+#include "vgic.h"
+
+#include <asm/sysreg.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+
+#define MAX_LRS		16
+#define HCR_IE_MASK	GENMASK_ULL(7, 1)
+#define VMCR_GROUPS	(ICH_VMCR_EL2_VENG0 | ICH_VMCR_EL2_VENG1)
+#define NR_IRQS		576	/* Include pINTIDs 544 through 559. */
+
+struct lr_case {
+	u8 state;
+	bool hw;
+	bool bit41;
+};
+
+/* Bit 41 is EOI for HW=0 and pINTID[9] for HW=1. Omit HW=1, State=11. */
+static const struct lr_case lr_cases[] = {
+	{ 0, false, false },
+	{ 0, false, true  },
+	{ 1, false, false },
+	{ 1, false, true  },
+	{ 2, false, false },
+	{ 2, false, true  },
+	{ 3, false, false },
+	{ 3, false, true  },
+	{ 0, true,  false },
+	{ 0, true,  true  },
+	{ 1, true,  false },
+	{ 1, true,  true  },
+	{ 2, true,  false },
+	{ 2, true,  true  },
+};
+
+static u64 make_lr(unsigned int slot, const struct lr_case *c)
+{
+	u32 intid = MIN_SPI + slot;
+	u64 lr = FIELD_PREP(ICH_LR_STATE, c->state) | intid;
+
+	if (c->hw) {
+		u32 pintid = intid | (c->bit41 ? BIT(9) : 0);
+
+		lr |= ICH_LR_HW | FIELD_PREP(ICH_LR_PHYS_ID_MASK, pintid);
+	} else if (c->bit41) {
+		lr |= ICH_LR_EOI;
+	}
+
+	return lr;
+}
+
+static void program_lrs(const u64 *lrs, unsigned int nr_lr)
+{
+#define WRITE_LR(n)							\
+	do {								\
+		if (nr_lr > (n))					\
+			write_sysreg_s(lrs[n], SYS_ICH_LR##n##_EL2);	\
+	} while (0)
+
+	WRITE_LR(0);
+	WRITE_LR(1);
+	WRITE_LR(2);
+	WRITE_LR(3);
+	WRITE_LR(4);
+	WRITE_LR(5);
+	WRITE_LR(6);
+	WRITE_LR(7);
+	WRITE_LR(8);
+	WRITE_LR(9);
+	WRITE_LR(10);
+	WRITE_LR(11);
+	WRITE_LR(12);
+	WRITE_LR(13);
+	WRITE_LR(14);
+	WRITE_LR(15);
+#undef WRITE_LR
+	isb();
+}
+
+static void check_state(const u64 *lrs, unsigned int nr_lr, u64 hcr, u64 vmcr)
+{
+	u64 eisr = 0, elrsr = 0, misr = 0;
+	u64 actual_eisr, actual_elrsr, actual_misr;
+	unsigned int valid = 0;
+	bool pending = false;
+
+	write_sysreg_s(vmcr, SYS_ICH_VMCR_EL2);
+	write_sysreg_s(hcr, SYS_ICH_HCR_EL2);
+	isb();
+
+	for (unsigned int i = 0; i < nr_lr; i++) {
+		u64 lr = lrs[i];
+
+		if (lr & ICH_LR_STATE) {
+			valid++;
+			pending |= (lr & ICH_LR_STATE) == ICH_LR_PENDING_BIT;
+			continue;
+		}
+		if (!(lr & ICH_LR_HW) && (lr & ICH_LR_EOI))
+			eisr |= BIT_ULL(i);
+		if ((lr & ICH_LR_HW) || !(lr & ICH_LR_EOI))
+			elrsr |= BIT_ULL(i);
+	}
+
+	if (eisr)
+		misr |= ICH_MISR_EL2_EOI;
+	if ((hcr & ICH_HCR_EL2_UIE) && valid <= 1)
+		misr |= ICH_MISR_EL2_U;
+	if ((hcr & ICH_HCR_EL2_LRENPIE) &&
+	    FIELD_GET(ICH_HCR_EL2_EOIcount_MASK, hcr))
+		misr |= ICH_MISR_EL2_LRENP;
+	if ((hcr & ICH_HCR_EL2_NPIE) && !pending)
+		misr |= ICH_MISR_EL2_NP;
+	if ((hcr & ICH_HCR_EL2_VGrp0EIE) && (vmcr & ICH_VMCR_EL2_VENG0))
+		misr |= ICH_MISR_EL2_VGrp0E;
+	if ((hcr & ICH_HCR_EL2_VGrp0DIE) && !(vmcr & ICH_VMCR_EL2_VENG0))
+		misr |= ICH_MISR_EL2_VGrp0D;
+	if ((hcr & ICH_HCR_EL2_VGrp1EIE) && (vmcr & ICH_VMCR_EL2_VENG1))
+		misr |= ICH_MISR_EL2_VGrp1E;
+	if ((hcr & ICH_HCR_EL2_VGrp1DIE) && !(vmcr & ICH_VMCR_EL2_VENG1))
+		misr |= ICH_MISR_EL2_VGrp1D;
+
+	actual_eisr = read_sysreg_s(SYS_ICH_EISR_EL2);
+	actual_elrsr = read_sysreg_s(SYS_ICH_ELRSR_EL2);
+	actual_misr = read_sysreg_s(SYS_ICH_MISR_EL2);
+
+	GUEST_ASSERT_EQ(actual_eisr, eisr);
+	GUEST_ASSERT_EQ(actual_elrsr, elrsr);
+	GUEST_ASSERT_EQ(actual_misr, misr);
+}
+
+static void test_matrix(const u64 *lrs, unsigned int nr_lr)
+{
+	program_lrs(lrs, nr_lr);
+	for (unsigned int vmcr = 0; vmcr <= VMCR_GROUPS; vmcr++) {
+		for (unsigned int count = 0; count < 2; count++) {
+			for (unsigned int en = 0; en < 2; en++) {
+				u64 base = FIELD_PREP(ICH_HCR_EL2_EOIcount_MASK, count) |
+					   (en ? ICH_HCR_EL2_En : 0);
+
+				for (unsigned int ie = 0; ie <= FIELD_MAX(HCR_IE_MASK); ie++)
+					check_state(lrs, nr_lr,
+						    base | FIELD_PREP(HCR_IE_MASK, ie),
+						    vmcr);
+			}
+		}
+	}
+}
+
+static void guest_code(void)
+{
+	static const struct lr_case eoi_invalid = { 0, false, true };
+	static const struct lr_case valid_cases[] = {
+		{ 1, false, false },
+		{ 2, false, false },
+		{ 3, false, false },
+	};
+	u64 lrs[MAX_LRS] = {};
+	unsigned int nr_lr;
+
+	GUEST_ASSERT_EQ(get_current_el(), 2);
+	asm volatile("msr daifset, #0x3" ::: "memory");
+	nr_lr = FIELD_GET(ICH_VTR_EL2_ListRegs_MASK, read_sysreg_s(SYS_ICH_VTR_EL2)) + 1;
+	GUEST_ASSERT(nr_lr <= MAX_LRS);
+
+	for (unsigned int i = 0; i < nr_lr; i++) {
+		for (unsigned int c = 0; c < ARRAY_SIZE(lr_cases); c++) {
+			lrs[i] = make_lr(i, &lr_cases[c]);
+			program_lrs(lrs, nr_lr);
+			check_state(lrs, nr_lr, 0, 0);
+			check_state(lrs, nr_lr, HCR_IE_MASK | ICH_HCR_EL2_En, VMCR_GROUPS);
+		}
+		lrs[i] = 0;
+	}
+
+	/* All LRs clear, then no empty LR with zero, one and two valid LRs. */
+	test_matrix(lrs, nr_lr);
+	for (unsigned int i = 0; i < nr_lr; i++)
+		lrs[i] = make_lr(i, &eoi_invalid);
+	test_matrix(lrs, nr_lr);
+	for (unsigned int s = 0; s < ARRAY_SIZE(valid_cases); s++) {
+		lrs[0] = make_lr(0, &valid_cases[s]);
+		test_matrix(lrs, nr_lr);
+	}
+	if (nr_lr >= 2) {
+		static const struct lr_case hw_pending = { 1, true, false };
+
+		lrs[0] = make_lr(0, &valid_cases[1]);
+		lrs[nr_lr - 1] = make_lr(nr_lr - 1, &hw_pending);
+		test_matrix(lrs, nr_lr);
+	}
+
+	/* With three or more LRs, split invalid entries between EISR and ELRSR. */
+	lrs[nr_lr - 1] = 0;
+	program_lrs(lrs, nr_lr);
+	for (unsigned int count = 0; count <= FIELD_MAX(ICH_HCR_EL2_EOIcount_MASK); count++)
+		check_state(lrs, nr_lr, ICH_HCR_EL2_UIE | ICH_HCR_EL2_LRENPIE |
+			    FIELD_PREP(ICH_HCR_EL2_EOIcount_MASK, count), 0);
+
+	/* Rotate the encodings across the LRs. */
+	for (unsigned int base = 0; base < ARRAY_SIZE(lr_cases); base++) {
+		u64 count = FIELD_PREP(ICH_HCR_EL2_EOIcount_MASK, base & 1);
+		u64 vmcr = (base >> 1) & VMCR_GROUPS;
+
+		for (unsigned int i = 0; i < nr_lr; i++)
+			lrs[i] = make_lr(i, &lr_cases[(base + i) % ARRAY_SIZE(lr_cases)]);
+		program_lrs(lrs, nr_lr);
+		for (unsigned int ie = 0; ie <= FIELD_MAX(HCR_IE_MASK); ie++)
+			check_state(lrs, nr_lr, count | FIELD_PREP(HCR_IE_MASK, ie), vmcr);
+	}
+
+	write_sysreg_s(0, SYS_ICH_HCR_EL2);
+	isb();
+	GUEST_DONE();
+}
+
+int main(void)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct ucall uc;
+	u64 cmd;
+
+	ksft_print_header();
+	TEST_REQUIRE(test_supports_el2());
+	test_disable_default_vgic();
+	vm = vm_create(1);
+	vm->arch.gic_fd = __vgic_v3_setup(vm, 1, NR_IRQS);
+	TEST_ASSERT(vm->arch.gic_fd >= 0, "Failed to create VGICv3");
+	vm->arch.has_gic = true;
+	vcpu = vm_vcpu_add(vm, 0, guest_code);
+	kvm_arch_vm_finalize_vcpus(vm);
+	vm_init_descriptor_tables(vm);
+	vcpu_init_descriptor_tables(vcpu);
+	ksft_set_plan(1);
+
+	vcpu_run(vcpu);
+	cmd = get_ucall(vcpu, &uc);
+	if (cmd == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(cmd, UCALL_DONE);
+	kvm_vm_free(vm);
+	ksft_test_result_pass("Nested GICv3 ELRSR, EISR and MISR\n");
+	ksft_finished();
+}
-- 
2.34.1

