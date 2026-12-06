Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565320;
	b=IrYUZ0slQvFh+Psfrqy2tplsEwuDuaLxvS1wZihuvprKgRXPqTCHnu/09/7PfsDPLJeW
	 CpGbPiaD7L9S/qZWE+ZrhfDgaewmSzzoBixYekk8HLGMpBz0vJa01ugMZx6ws0YmCb/5s
	 JJipVq0DfW6dwqc0ZP9fCAgoWmaRVEJmRIoopAxq++qsuUyue9tiQp5CW+cRCyOUybyT9
	 ZSExofCNXHxQdVTRrVRfGaPzFZ+69F4Ln/wH++WnM9H0DTJTg0SCr4CKIAZas9A82wxPv
	 pImgNkBEh6PTGiduq9pnukaywHUTfBFIsah2bcxbMEq4PWAz+NOYVdd93VM2lerhawg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565320;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ErwJw6Qu7XMCT81SnUn8QPaGvcJBHTBoPmMTfFxbObY=;
	b=I3aQLm5anNnZ8f2uIT+KHKv+IEyXfOV5Z6ErjLuKXe0yL96sIHknPnppnZ0CxKsVvIi8
	 A4pm0Xwm1HZD7u2VqIWfnvfeG4V6wIMcC6hU1PstGabC/kvrMnSPer5sNuohrfGHWIp6a
	 pIxyGimc9E7NAicOIIarwDj5bXlH/Ccmw8rbHT6DTJ/FKpCnTn+Med/7HkryRl2hHXnt1
	 1R/1+P1tR+WCT+YfdqqrbQmPYSnCuvHE2AiCNGBboGONViBDoWZWCYNs4IO94iPWxLX+l
	 jsiPPQKrT/ocu1lFU6uZ+pc/NmgZEDxEhgMJv78kLVSvd005yULo0UwtOmyBVKpsVCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=giQ3ZtEr;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3BE5606A32F
	for <kvmarm@lists.linux.dev>; Sun,  6 Dec 2026 13:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3BE5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=giQ3ZtEr
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 883891477;
	Sun,  6 Dec 2026 05:55:16 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 567E63F632;
	Sun,  6 Dec 2026 05:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565319; bh=inTQ6eGh15JlqK5QvhYmUfzRjfSVnb9sLksVN/PILUc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=giQ3ZtEreAQ6oeKzjFtC1EVWvhA0t0jvtWkCUrxXVoeKN7oVs3NeZKJZ1Wt3RkVfe
	 7p1eFPy2GQRF/AsR05DCve1Jby0fa6HZiGyEP7ZcLL0KIhYIS4p7lzDX5ziGGvfWOf
	 pwHSHdzcCjkF3DKS+rxn4Tb6cJSr6ywwprBJRzp0=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Ricardo Koller <ricarkol@google.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 09/10] KVM: arm64: selftests: Add vgic_dist_reenable test
Date: Sun,  6 Dec 2026 13:53:53 +0000
Message-Id: <20261206135354.1519499-10-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206135354.1519499-1-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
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

Add a selftest checking that interrupts made pending while
GICD_CTLR.EnableGrp1 is clear are delivered once the distributor is
re-enabled. Covers a level SPI (KVM_IRQ_LINE), the virtual timer
(HW-mapped PPI), and an LPI (KVM_SIGNAL_MSI).

Signed-off-by: Jia He <justin.he@arm.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/arm64/vgic_dist_reenable.c  | 228 ++++++++++++++++++
 2 files changed, 229 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/arm64/vgic_dist_reenable.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 17a4256e9081..b51cdf07cb9c 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -194,6 +194,7 @@ TEST_GEN_PROGS_arm64 += arm64/set_id_regs
 TEST_GEN_PROGS_arm64 += arm64/smccc_filter
 TEST_GEN_PROGS_arm64 += arm64/stage2_block_transitions
 TEST_GEN_PROGS_arm64 += arm64/vcpu_width_config
+TEST_GEN_PROGS_arm64 += arm64/vgic_dist_reenable
 TEST_GEN_PROGS_arm64 += arm64/vgic_init
 TEST_GEN_PROGS_arm64 += arm64/vgic_irq
 TEST_GEN_PROGS_arm64 += arm64/vgic_its_save
diff --git a/tools/testing/selftests/kvm/arm64/vgic_dist_reenable.c b/tools/testing/selftests/kvm/arm64/vgic_dist_reenable.c
new file mode 100644
index 000000000000..c3a05cc9c007
--- /dev/null
+++ b/tools/testing/selftests/kvm/arm64/vgic_dist_reenable.c
@@ -0,0 +1,228 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * vgic_dist_reenable - check that interrupts made pending while the
+ * distributor is disabled are taken once the guest enables it again.
+ *
+ * Each interrupt becomes pending with GICD_CTLR.EnableGrp1 clear: a level SPI
+ * driven by userspace with KVM_IRQ_LINE, which stays high, the virtual timer,
+ * which is a HW-mapped PPI, and an LPI signalled with KVM_SIGNAL_MSI.
+ */
+#include <linux/sizes.h>
+#include "kvm_util.h"
+#include "processor.h"
+#include "arch_timer.h"
+#include "gic.h"
+#include "gic_v3.h"
+#include "gic_v3_its.h"
+#include "vgic.h"
+#include "ucall.h"
+
+#define SPI_ID		(MIN_SPI + 3)
+#define LPI_ID		8192
+#define WAIT_MS		100
+#define TEST_MEMSLOT	1
+
+enum { SYNC_SPI_RAISE = 1, SYNC_SPI_LOWER, SYNC_LPI };
+
+static unsigned int spi_irqs, timer_irqs, lpi_irqs;
+static u32 vtimer_irq;
+
+static struct {
+	gpa_t	device_table;
+	gpa_t	collection_table;
+	gpa_t	cmdq;
+	void	*cmdq_va;
+	gpa_t	itt;
+	gpa_t	prop_table;
+	gpa_t	pend_table;
+} its_data;
+
+static void guest_irq(struct ex_regs *regs)
+{
+	unsigned int intid = gic_get_and_ack_irq();
+
+	if (intid == IAR_SPURIOUS)
+		return;
+
+	if (intid == SPI_ID) {
+		/* Still high until userspace lowers it */
+		gic_irq_disable(SPI_ID);
+		WRITE_ONCE(spi_irqs, spi_irqs + 1);
+	} else if (intid == vtimer_irq) {
+		timer_set_ctl(VIRTUAL, CTL_IMASK);
+		WRITE_ONCE(timer_irqs, timer_irqs + 1);
+	} else if (intid == LPI_ID) {
+		WRITE_ONCE(lpi_irqs, lpi_irqs + 1);
+	} else {
+		GUEST_FAIL("unexpected IRQ %u", intid);
+	}
+	gic_set_eoi(intid);
+}
+
+static void dist_set(u32 ctlr)
+{
+	writel(ctlr, GICD_BASE_GVA + GICD_CTLR);
+	while (readl(GICD_BASE_GVA + GICD_CTLR) & GICD_CTLR_RWP)
+		cpu_relax();
+}
+
+static void spin_ms(unsigned int ms)
+{
+	u64 end = timer_get_cntct(VIRTUAL) + msec_to_cycles(ms);
+
+	while (timer_get_cntct(VIRTUAL) < end)
+		cpu_relax();
+}
+
+static void wait_for(unsigned int *count)
+{
+	u64 end = timer_get_cntct(VIRTUAL) + msec_to_cycles(WAIT_MS);
+
+	while (!READ_ONCE(*count) && timer_get_cntct(VIRTUAL) < end)
+		cpu_relax();
+}
+
+/* Map event 0 of device 0 to LPI_ID on vCPU 0 */
+static void guest_setup_lpi(void)
+{
+	gic_rdist_enable_lpis(its_data.prop_table, SZ_64K, its_data.pend_table);
+	its_init(its_data.collection_table, SZ_64K, its_data.device_table, SZ_64K,
+		 its_data.cmdq, SZ_64K);
+	its_send_mapc_cmd(its_data.cmdq_va, 0, 0, true);
+	its_send_mapd_cmd(its_data.cmdq_va, 0, its_data.itt, SZ_64K, true);
+	its_send_mapti_cmd(its_data.cmdq_va, 0, 0, 0, LPI_ID);
+	its_send_invall_cmd(its_data.cmdq_va, 0);
+	its_send_sync_cmd(its_data.cmdq_va, 0);
+}
+
+static void guest_code(void)
+{
+	u32 ctlr;
+
+	gic_init(GIC_V3, 1);
+	guest_setup_lpi();
+	ctlr = readl(GICD_BASE_GVA + GICD_CTLR);
+	gic_irq_enable(SPI_ID);
+	gic_irq_enable(vtimer_irq);
+
+	/* SPI: raised by userspace while the distributor is off */
+	local_irq_disable();
+	dist_set(0);
+	GUEST_SYNC(SYNC_SPI_RAISE);
+	dist_set(ctlr);
+	local_irq_enable();
+	wait_for(&spi_irqs);
+	GUEST_SYNC(SYNC_SPI_LOWER);
+
+	/* vtimer: expires while the distributor is off */
+	local_irq_disable();
+	dist_set(0);
+	timer_set_cval(VIRTUAL, timer_get_cntct(VIRTUAL) + msec_to_cycles(1));
+	timer_set_ctl(VIRTUAL, CTL_ENABLE);
+	while (!(timer_get_ctl(VIRTUAL) & CTL_ISTATUS))
+		cpu_relax();
+	/* Let the host observe the expiry before the distributor comes back */
+	spin_ms(5);
+	dist_set(ctlr);
+	local_irq_enable();
+	wait_for(&timer_irqs);
+
+	/* LPI: an MSI is sent while the distributor is off */
+	local_irq_disable();
+	dist_set(0);
+	GUEST_SYNC(SYNC_LPI);
+	dist_set(ctlr);
+	local_irq_enable();
+	wait_for(&lpi_irqs);
+
+	__GUEST_ASSERT(spi_irqs == 1 && timer_irqs == 1 && lpi_irqs == 1,
+		       "raised while the distributor was disabled: SPI %u IRQs, vtimer %u IRQs, LPI %u IRQs",
+		       spi_irqs, timer_irqs, lpi_irqs);
+
+	GUEST_DONE();
+}
+
+static void setup_its_data(struct kvm_vm *vm)
+{
+	size_t pages_64k = vm_calc_num_guest_pages(vm->mode, SZ_64K);
+	/* Device, collection and LPI property tables, command queue, ITT, LPI pending table */
+	size_t sz = 6 * SZ_64K;
+	gpa_t base = ((vm_compute_max_gfn(vm) + 1) * vm->page_size) - sz;
+	u8 *prop;
+
+	vm_override_mem_region(vm, MEM_REGION_TEST_EXTRA, VM_MEM_SRC_ANONYMOUS,
+			       base, TEST_MEMSLOT, sz / vm->page_size);
+
+	its_data.device_table = vm_phy_pages_alloc(vm, pages_64k, MEM_REGION_TEST_EXTRA);
+	its_data.collection_table = vm_phy_pages_alloc(vm, pages_64k, MEM_REGION_TEST_EXTRA);
+	its_data.cmdq = vm_phy_pages_alloc(vm, pages_64k, MEM_REGION_TEST_EXTRA);
+	virt_map(vm, its_data.cmdq, its_data.cmdq, pages_64k);
+	its_data.cmdq_va = (void *)its_data.cmdq;
+	its_data.itt = vm_phy_pages_alloc(vm, pages_64k, MEM_REGION_TEST_EXTRA);
+	its_data.prop_table = vm_phy_pages_alloc(vm, pages_64k, MEM_REGION_TEST_EXTRA);
+	its_data.pend_table = vm_phy_pages_alloc(vm, pages_64k, MEM_REGION_TEST_EXTRA);
+
+	prop = addr_gpa2hva(vm, its_data.prop_table);
+	prop[LPI_ID - 8192] = 0xa0 | LPI_PROP_GROUP1 | LPI_PROP_ENABLED;
+
+	sync_global_to_guest(vm, its_data);
+}
+
+static void signal_lpi(struct kvm_vm *vm)
+{
+	gpa_t db = GITS_BASE_GPA + GITS_TRANSLATER;
+	struct kvm_msi msi = {
+		.address_lo	= db,
+		.address_hi	= db >> 32,
+		.data		= 0,
+		.devid		= 0,
+		.flags		= KVM_MSI_VALID_DEVID,
+	};
+
+	/* 1 means the MSI was translated by the ITS */
+	TEST_ASSERT(__vm_ioctl(vm, KVM_SIGNAL_MSI, &msi) == 1,
+		    "KVM_SIGNAL_MSI failed");
+}
+
+int main(void)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct ucall uc;
+	int its_fd;
+
+	TEST_REQUIRE(kvm_supports_vgic_v3());
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	vm_init_descriptor_tables(vm);
+	vcpu_init_descriptor_tables(vcpu);
+	vm_install_exception_handler(vm, VECTOR_IRQ_CURRENT, guest_irq);
+	vtimer_irq = vcpu_get_vtimer_irq(vcpu);
+	sync_global_to_guest(vm, vtimer_irq);
+	its_fd = vgic_its_setup(vm);
+	setup_its_data(vm);
+
+	for (;;) {
+		vcpu_run(vcpu);
+		TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_MMIO);
+		switch (get_ucall(vcpu, &uc)) {
+		case UCALL_SYNC:
+			if (uc.args[1] == SYNC_LPI)
+				signal_lpi(vm);
+			else
+				kvm_arm_irq_line(vm, SPI_ID,
+						 uc.args[1] == SYNC_SPI_RAISE);
+			break;
+		case UCALL_ABORT:
+			REPORT_GUEST_ASSERT(uc);
+			break;
+		case UCALL_DONE:
+			pr_info("PASS: SPI, vtimer and LPI made pending while the distributor was disabled were delivered\n");
+			close(its_fd);
+			kvm_vm_free(vm);
+			return 0;
+		default:
+			TEST_FAIL("unexpected ucall %lu", uc.cmd);
+		}
+	}
+}
-- 
2.34.1

