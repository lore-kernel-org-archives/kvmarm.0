Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798423820;
	b=alSzTJNYN23u8RQ2IWPdJNrYnfc934XVbxM0TuLiE7NfAJrD8QGGfDLNvLDORAYcahHO
	 gM5SyNmzWy6nvve40V5+R0NU/ZFBouVFmQq8HkkKVBaL38nSs0arosFIamu+KDZ2dgK7o
	 rXmqkV4qLsGvk2HcRaaqtzwpopVTSxbXDCMJYSgM+eLbu21VCpeyLoAE39ZCHizk7gGgj
	 07DNhj0zN2Py4IpNu+4dpry5wjalZ4yIVwW/ZT6DoRYHtKSSA+92pnshehhDnSA9BF44n
	 mnX56kfC5D2OdQwVGnJ9G33okmi3KaN+IxBLibk8R8Vqhj3H9Ojh45/5yGVH0rTY4yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798423820;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fxt0Qs2gr+1V24mo/x71I2X19TBTwbjRe7OQUXnmI5A=;
	b=4gmpjUOE8l0N37nBJctwiY9KVULVrHxln1/CZKtPqLsgHBzvcULIuQ+B8ompHLWBUP2J
	 2GyBs4RaU5VXbAOsUCWeX2ZHLcWwYOaQu1keXwnjuF1IIhZPMLTqpyZqsvIiXb7nQmO1w
	 YV5M0yJvqyUcOuoBEJOz9IZKZJPH412kpommmgzWNq6KO/MB83eythhYkZxl7nEEJRfu8
	 scu9mL1nO/iwg38d+c2YXkYBRPOHbqvel7vOP5TrlAkHs2eDXh9ZqYbvfwKPX/eEEgYyr
	 LXhcEaoVRusFttNRRrJNT7jdIFDLTSpAQNdWdCjMYwkXb/8oV7p8P9iTDXiGL6mG1pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SCLx8g4E;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 639A9606A31F
	for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 02:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 639A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SCLx8g4E
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 452CA143D;
	Sun, 27 Dec 2026 18:10:17 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.197.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id DF5CB3F85F;
	Sun, 27 Dec 2026 18:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798423819; bh=rEv9j+b0bG/ldxvGlNbelua4EOboWVTT8P/ApGnYMnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SCLx8g4EGMLq79N6c6rewG0gSxzNsa+i7q/WtNHTEYa/PCKvLgRFXewLzY05XMtgy
	 5qjmlCj2fAP9mkhtm+LmAAG3YMZCjbzr484bvomeoJO3ZFC3LHhRqDcobz8hixl4et
	 2D3+mKfZUmeIJ55gkQN21XQAceoHZD5myFDiGFQM=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	WeiLin.Chang@arm.com,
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
Subject: [PATCH v3 2/2] KVM: selftests: arm64: Test nested GICv3 ELRSR/EISR/MISR emulation
Date: Mon, 28 Dec 2026 02:09:45 +0000
Message-Id: <20261228020945.1175235-3-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228020945.1175235-1-justin.he@arm.com>
References: <20261228020945.1175235-1-justin.he@arm.com>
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

Each LR gets its own SPI vINTID in [32, 47]. When HW is set, LR bit 41
is pINTID[9] instead of EOI, so testing HW=1 with bit 41 clear and set
uses two SPI ranges: [32, 47] and [544, 559]. Configure the vGICv3 with
576 interrupts to cover 559 while meeting the 32-interrupt alignment
requirement.

Signed-off-by: Jia He <justin.he@arm.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/arm64/vgic_v3_nested_mi.c   | 251 ++++++++++++++++++
 2 files changed, 252 insertions(+)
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
index 000000000000..47f99cd44bbf
--- /dev/null
+++ b/tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c
@@ -0,0 +1,251 @@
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
+#define MAX_LRS			16
+#define HCR_IE_MASK		GENMASK_ULL(7, 1)
+#define VMCR_GROUPS		(ICH_VMCR_EL2_VENG0 | ICH_VMCR_EL2_VENG1)
+
+#define LOW_PINTID_BASE		MIN_SPI
+#define HIGH_PINTID_BASE	(MIN_SPI + BIT(9))
+#define NR_IRQS			576
+#define NR_ENCODINGS		14
+
+static u64 make_lr(unsigned int slot, u8 state, bool eoi)
+{
+	u64 lr = FIELD_PREP(ICH_LR_STATE, state) | (MIN_SPI + slot);
+
+	return eoi ? (lr | ICH_LR_EOI) : lr;
+}
+
+static u64 make_hw_lr(unsigned int slot, u8 state, u32 pintid_base)
+{
+	u32 pintid = pintid_base + slot;
+
+	return FIELD_PREP(ICH_LR_STATE, state) | ICH_LR_HW |
+	       FIELD_PREP(ICH_LR_PHYS_ID_MASK, pintid) | (MIN_SPI + slot);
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
+static void check_single_lr(u64 *lrs, unsigned int nr_lr,
+			    unsigned int slot, u64 lr)
+{
+	lrs[slot] = lr;
+	program_lrs(lrs, nr_lr);
+	check_state(lrs, nr_lr, 0, 0);
+	check_state(lrs, nr_lr, HCR_IE_MASK | ICH_HCR_EL2_En, VMCR_GROUPS);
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
+	static u64 encodings[MAX_LRS][NR_ENCODINGS];
+	u64 lrs[MAX_LRS] = {};
+	unsigned int nr_lr;
+
+	GUEST_ASSERT_EQ(get_current_el(), 2);
+	local_irq_disable();
+	nr_lr = FIELD_GET(ICH_VTR_EL2_ListRegs_MASK, read_sysreg_s(SYS_ICH_VTR_EL2)) + 1;
+	GUEST_ASSERT(nr_lr <= MAX_LRS);
+
+	for (unsigned int i = 0; i < nr_lr; i++) {
+		unsigned int n = 0;
+
+		for (u8 state = 0b00; state <= 0b11; state++) {
+			encodings[i][n++] = make_lr(i, state, false);
+			encodings[i][n++] = make_lr(i, state, true);
+		}
+
+		/* HW=1, State=0b11 is architecturally invalid. */
+		for (u8 state = 0b00; state <= 0b10; state++) {
+			encodings[i][n++] = make_hw_lr(i, state, LOW_PINTID_BASE);
+			encodings[i][n++] = make_hw_lr(i, state, HIGH_PINTID_BASE);
+		}
+
+		GUEST_ASSERT_EQ(n, NR_ENCODINGS);
+		for (unsigned int j = 0; j < n; j++)
+			check_single_lr(lrs, nr_lr, i, encodings[i][j]);
+		lrs[i] = 0;
+	}
+
+	/* All LRs clear, then no empty LR with zero, one and two valid LRs. */
+	test_matrix(lrs, nr_lr);
+	for (unsigned int i = 0; i < nr_lr; i++)
+		lrs[i] = make_lr(i, 0b00, true);
+	test_matrix(lrs, nr_lr);
+	for (u8 state = 0b01; state <= 0b11; state++) {
+		lrs[0] = make_lr(0, state, false);
+		test_matrix(lrs, nr_lr);
+	}
+	if (nr_lr >= 2) {
+		lrs[0] = make_lr(0, 0b10, false);
+		lrs[nr_lr - 1] = make_hw_lr(nr_lr - 1, 0b01, LOW_PINTID_BASE);
+		test_matrix(lrs, nr_lr);
+		check_single_lr(lrs, nr_lr, 0, make_lr(0, 0b11, false));
+		check_single_lr(lrs, nr_lr, nr_lr - 1,
+				make_hw_lr(nr_lr - 1, 0b00, HIGH_PINTID_BASE));
+		lrs[0] = make_lr(0, 0b10, false);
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
+	for (unsigned int base = 0; base < NR_ENCODINGS; base++) {
+		u64 count = FIELD_PREP(ICH_HCR_EL2_EOIcount_MASK, base & 1);
+		u64 vmcr = (base >> 1) & VMCR_GROUPS;
+
+		for (unsigned int i = 0; i < nr_lr; i++)
+			lrs[i] = encodings[i][(base + i) % NR_ENCODINGS];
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
+	struct kvm_vcpu_init init;
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct ucall uc;
+	int gic_fd;
+	u64 cmd;
+
+	ksft_print_header();
+	TEST_REQUIRE(test_supports_el2());
+	test_disable_default_vgic();
+
+	vm = vm_create(1);
+	kvm_get_default_vcpu_target(vm, &init);
+	init.features[0] |= BIT(KVM_ARM_VCPU_HAS_EL2);
+	vcpu = aarch64_vcpu_add(vm, 0, &init, guest_code);
+	gic_fd = vgic_v3_setup(vm, 1, NR_IRQS);
+	TEST_ASSERT(gic_fd >= 0, "Failed to create VGICv3");
+	vm_init_descriptor_tables(vm);
+	vcpu_init_descriptor_tables(vcpu);
+	ksft_set_plan(1);
+
+	vcpu_run(vcpu);
+	cmd = get_ucall(vcpu, &uc);
+	if (cmd == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(cmd, UCALL_DONE);
+	close(gic_fd);
+	kvm_vm_free(vm);
+	ksft_test_result_pass("Nested GICv3 ELRSR, EISR and MISR\n");
+	ksft_finished();
+}
-- 
2.34.1

