Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272162;
	b=Dm6IQr3ioaJqQ4s7xFr8ee098L9B1kBmO7z5jSrohPq9WGwztXKJPiawXHX3rZb4r55E
	 C5+CSQ1qMSFDm3jp+dmr7vMrbPPGxkt8yOxaJZaK2YXjJE1Gnxh2Jy8Gzt9V27eZDZzYv
	 rDsU8GUREJ9E/pEKykkDZ5hE2xYRt5GmM77RhRMd1rjNyqT/Zo0I16+pGjkB0pKBnO87x
	 yaXcgfybmvH33J89ohK7xAXmpfff0xtIRrwU7hJkqnfa9L1PICrcs2kDxZSe1SwH+Ya3E
	 Y5A7z3IgVCmcNLm/k3YsgkNrEd2Pe3BoAqI2u6lmIm+T/vudg0feBwQcW/jjqJGAWgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272162;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=29O2Uc7StX/76bcKcs1DPdXJi/lXYJ1xf31+Q3XE2Lk=;
	b=eF9iprIxVlC1ujgrRo6xq+R5+nVDhVRafPgbwcA2XOtS81JWsfA7ZDE17/t8ILglFMmm
	 S0rYsuwf+o+qcI1lvFmXEiO0UZqfx07d2sB/CBA3tBQqCFUaOCTt3fASetwmZubaDTT2M
	 31xC/5mTVvoglIAE14sJkEc8heXdyaKPTtypnErvWX0+jmLDrOOzyX2Dxs3z6NOqFovgT
	 9qhP736ylN5I3z1BhRJS43cPtlvx2omasoJj/GpGxTkXZC/KHgE7lxKI0XTgqApEypBLx
	 Nr30swhBOq8RwVT4YtWW+t3rwwgb9BU/FAJDPgdNiQUxTXa7gpiJcQahwcJ+FN4URGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=atxwbHNV;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E9B60A2606
	for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 08:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E9B60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=atxwbHNV
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=29O2Uc7StX/76bcKcs1DPdXJi/lXYJ1xf31+Q3XE2Lk=;
	b=atxwbHNVHZYAoyM5VBwYUOfeJL6nPaciRY2++eV29tktCmKadBSE7wVHXSM05G59jQPkncMPT
	QNDk6Fg5xfFXgBZ1jBhimVdTspMZ/1iEmiLARk9INSYx62SxLx/6sycq0nl8a1T5FGwopUX6Kbc
	vXuhsAFS9ENwwjGnZCW66t0=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jxFR35v9NznTZN;
	Sat, 26 Dec 2026 16:01:03 +0800 (CST)
Received: from kwepemr100010.china.huawei.com (unknown [7.202.195.125])
	by mail.maildlp.com (Postfix) with ESMTPS id C82C440586;
	Sat, 26 Dec 2026 16:02:37 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr100010.china.huawei.com
 (7.202.195.125) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 26 Dec
 2026 16:02:36 +0800
From: Tian Zheng <zhengtian10@huawei.com>
To: <pbonzini@redhat.com>, <corbet@lwn.net>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <maz@kernel.org>, <oupton@kernel.org>,
	<zhengtian10@huawei.com>
CC: <seanjc@google.com>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<mark.rutland@arm.com>, <fuad.tabba@linux.dev>, <joey.gouly@arm.com>,
	<seiden@linux.ibm.com>, <suzuki.poulose@arm.com>, <yuzenghui@huawei.com>,
	<kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<linuxarm@huawei.com>, <wangzhou1@hisilicon.com>, <yangjinqian1@huawei.com>,
	<caijian18@h-partners.com>, <chenxuebin4@huawei.com>,
	<tangchengchang@huawei.com>, <liuyonglong@huawei.com>,
	<yezhenyu2@huawei.com>, <yubihong@huawei.com>, <leo.bras@arm.com>
Subject: [PATCH v6 13/13] KVM: arm64: selftests: Add HDBSS buffer size ioctl interface test
Date: Sat, 26 Dec 2026 16:02:23 +0800
Message-ID: <20261226080223.1666764-14-zhengtian10@huawei.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261226080223.1666764-1-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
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
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemr100010.china.huawei.com (7.202.195.125)

Add a selftest (arm64/hdbss_test) for the KVM_CAP_ARM_HDBSS_BUFFER_SIZE
interface, covering the CHECK_EXTENSION semantics (global max, per-VM
default and configured values), the accepted sizes (powers of two in
[SZ_4K, SZ_2M], the lower bound independent of the page size), the
rejection paths (invalid sizes, a different size while a vCPU still
holds a buffer, including after the dirty-logging flag is cleared
with the vCPU idle, the dirty ring enabled), the repeatable and
same-value contracts while HDBSS is off, and the dirty-ring
interaction, where the size is derived from the ring at vCPU
creation (half the entries, clamped), superseding a size set before
the ring.

The tiny-ring cases (the 4KB minimum kept via the producer offset) run
only on 4K pages. The ring must be at least one page, so on 16KB/64KB
page systems the smallest legal ring already derives at or above the
minimum.  The default and derived-size assertions hold on any page
size.

The test does not run guest code.

Signed-off-by: Tian Zheng <zhengtian10@huawei.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../testing/selftests/kvm/arm64/hdbss_test.c  | 309 ++++++++++++++++++
 2 files changed, 310 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/arm64/hdbss_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 6e70ee45854e..3906502af961 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -197,6 +197,7 @@ TEST_GEN_PROGS_arm64 += arm64/hypercalls
 TEST_GEN_PROGS_arm64 += arm64/nv_pre_fault_memory_test
 TEST_GEN_PROGS_arm64 += arm64/nv_vncr_abort
 TEST_GEN_PROGS_arm64 += arm64/external_aborts
+TEST_GEN_PROGS_arm64 += arm64/hdbss_test
 TEST_GEN_PROGS_arm64 += arm64/mmio_sign_ext
 TEST_GEN_PROGS_arm64 += arm64/page_fault_test
 TEST_GEN_PROGS_arm64 += arm64/psci_test
diff --git a/tools/testing/selftests/kvm/arm64/hdbss_test.c b/tools/testing/selftests/kvm/arm64/hdbss_test.c
new file mode 100644
index 000000000000..afba39a7cdae
--- /dev/null
+++ b/tools/testing/selftests/kvm/arm64/hdbss_test.c
@@ -0,0 +1,309 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Test the KVM_CAP_ARM_HDBSS_BUFFER_SIZE ioctl interface: query
+ * semantics, accepted/rejected sizes, and the interaction with the
+ * dirty ring. Does not run guest code.
+ *
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd
+ * Author: Tian Zheng <zhengtian10@huawei.com>
+ */
+
+#include <errno.h>
+#include <linux/sizes.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#include "kvm_util.h"
+#include "test_util.h"
+
+/*
+ * The kernel default is PAGE_SIZE (derived from the running kernel for
+ * 16KB/64KB page systems); the kernel minimum is SZ_4K, independent of
+ * the page size.
+ */
+#define HDBSS_DEFAULT_SIZE	((u64)getpagesize())
+#define HDBSS_MIN_SIZE		SZ_4K
+#define HDBSS_MAX_SIZE		SZ_2M
+
+static bool hdbss_supported(void)
+{
+	return kvm_check_cap(KVM_CAP_ARM_HDBSS_BUFFER_SIZE) > 0;
+}
+
+static long hdbss_global_query(void)
+{
+	return (long)kvm_check_cap(KVM_CAP_ARM_HDBSS_BUFFER_SIZE);
+}
+
+static long hdbss_vm_query(struct kvm_vm *vm)
+{
+	return (long)vm_check_cap(vm, KVM_CAP_ARM_HDBSS_BUFFER_SIZE);
+}
+
+static int hdbss_set(struct kvm_vm *vm, u64 size)
+{
+	return __vm_enable_cap(vm, KVM_CAP_ARM_HDBSS_BUFFER_SIZE, size);
+}
+
+static void test_global_query(void)
+{
+	long ret;
+
+	ret = hdbss_global_query();
+	TEST_ASSERT(ret == HDBSS_MAX_SIZE,
+		    "Global HDBSS query returned %ld (0x%lx), expected %d (0x%x)",
+		    ret, ret, HDBSS_MAX_SIZE, HDBSS_MAX_SIZE);
+	pr_info("Global HDBSS max size: %ld bytes\n", ret);
+}
+
+static void test_vm_query_default(void)
+{
+	struct kvm_vm *vm;
+	long ret;
+
+	vm = vm_create_barebones();
+	ret = hdbss_vm_query(vm);
+	TEST_ASSERT(ret == HDBSS_DEFAULT_SIZE,
+		    "Per-VM HDBSS query (unconfigured) returned %ld, expected %ld",
+		    ret, (long)HDBSS_DEFAULT_SIZE);
+	pr_info("Default HDBSS buffer size: %ld bytes\n", ret);
+	kvm_vm_free(vm);
+}
+
+static void test_vm_query_after_set(u64 set_size)
+{
+	struct kvm_vm *vm;
+	long ret;
+
+	vm = vm_create_barebones();
+	TEST_ASSERT_EQ(hdbss_set(vm, set_size), 0);
+	ret = hdbss_vm_query(vm);
+	TEST_ASSERT(ret == (long)set_size,
+		    "Per-VM HDBSS query after set returned %ld, expected %lld",
+		    ret, (unsigned long long)set_size);
+	kvm_vm_free(vm);
+}
+
+static void test_set_valid(u64 size)
+{
+	struct kvm_vm *vm;
+	int ret;
+
+	vm = vm_create_barebones();
+	ret = hdbss_set(vm, size);
+	TEST_ASSERT(ret == 0,
+		    "Setting HDBSS buffer size to %lld (0x%llx) failed: %d (%s)",
+		    (unsigned long long)size, (unsigned long long)size,
+		    ret, strerror(errno));
+	pr_info("Set HDBSS buffer size to %lld bytes: OK\n",
+		(unsigned long long)size);
+	kvm_vm_free(vm);
+}
+
+static void test_set_invalid(u64 size, int expected_errno)
+{
+	struct kvm_vm *vm;
+	int ret;
+
+	vm = vm_create_barebones();
+	ret = hdbss_set(vm, size);
+	TEST_ASSERT(ret == -1 && errno == expected_errno,
+		    "HDBSS buffer size set to %lld (0x%llx) should fail with %d, got ret=%d errno=%d (%s)",
+		    (unsigned long long)size, (unsigned long long)size,
+		    expected_errno, ret, errno, strerror(errno));
+	kvm_vm_free(vm);
+}
+
+static void test_set_after_vcpu(void)
+{
+	struct kvm_vm *vm;
+	int ret;
+
+	vm = vm_create_barebones();
+	__vm_vcpu_add(vm, 0);
+	ret = hdbss_set(vm, SZ_64K);
+	TEST_ASSERT(ret == 0,
+		    "Setting HDBSS buffer size after vCPU creation (no buffers allocated) failed: %d (%s)",
+		    ret, strerror(errno));
+	pr_info("Set HDBSS after vCPU creation (no enable yet): allowed\n");
+	kvm_vm_free(vm);
+}
+
+/*
+ * With HDBSS enabled the per-vCPU buffers are allocated, so a
+ * different size is rejected with -EBUSY and setting the current
+ * size is allowed.  An invalid size still returns -EINVAL, as the
+ * validation runs first.
+ *
+ * The buffers are freed only when a vCPU processes the stage-2
+ * reload request in its run loop, so clearing the dirty-logging
+ * flag without running the vCPU keeps the -EBUSY answer in place.
+ */
+static void test_set_after_enable(void)
+{
+	struct kvm_vm *vm;
+	int ret;
+
+	vm = vm_create_barebones();
+	__vm_vcpu_add(vm, 0);
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, 0x10000000,
+				    1, 64, 0);
+	vm_mem_region_set_flags(vm, 1, KVM_MEM_LOG_DIRTY_PAGES);
+
+	ret = hdbss_set(vm, HDBSS_DEFAULT_SIZE);
+	TEST_ASSERT(ret == 0,
+		    "Setting the current size with HDBSS enabled should be allowed, got ret=%d errno=%d (%s)",
+		    ret, errno, strerror(errno));
+	pr_info("Set same size with HDBSS enabled: allowed\n");
+
+	ret = hdbss_set(vm, HDBSS_DEFAULT_SIZE * 2);
+	TEST_ASSERT(ret == -1 && errno == EBUSY,
+		    "Setting a different size with HDBSS enabled should fail with EBUSY, got ret=%d errno=%d",
+		    ret, errno);
+	pr_info("Set different size with HDBSS enabled: correctly rejected\n");
+
+	/* Validation runs before the EBUSY check. */
+	ret = hdbss_set(vm, 3);
+	TEST_ASSERT(ret == -1 && errno == EINVAL,
+		    "An invalid size with HDBSS enabled should fail with EINVAL, got ret=%d errno=%d (%s)",
+		    ret, errno, strerror(errno));
+	pr_info("Invalid size with HDBSS enabled: EINVAL wins over EBUSY\n");
+
+	/* The vCPU never processes the reload, so the buffers stay held. */
+	vm_mem_region_set_flags(vm, 1, 0);
+	ret = hdbss_set(vm, HDBSS_DEFAULT_SIZE * 2);
+	TEST_ASSERT(ret == -1 && errno == EBUSY,
+		    "Setting a different size after clearing the dirty-logging flag with the vCPU idle should fail with EBUSY, got ret=%d errno=%d",
+		    ret, errno);
+	pr_info("Set different size after disable with idle vCPU: still EBUSY\n");
+
+	kvm_vm_free(vm);
+}
+
+static void test_set_repeatable(void)
+{
+	struct kvm_vm *vm;
+
+	/* Repeatable while no vCPU exists and HDBSS is not active. */
+	vm = vm_create_barebones();
+	TEST_ASSERT_EQ(hdbss_set(vm, HDBSS_DEFAULT_SIZE), 0);
+	TEST_ASSERT_EQ(hdbss_set(vm, HDBSS_DEFAULT_SIZE * 2), 0);
+	TEST_ASSERT_EQ(hdbss_set(vm, HDBSS_MAX_SIZE), 0);
+	pr_info("HDBSS set is repeatable before vCPU creation\n");
+	kvm_vm_free(vm);
+}
+
+static void test_mutex_dirty_ring_then_hdbss(void)
+{
+	struct kvm_vm *vm;
+	int ret;
+
+	vm = vm_create_barebones();
+
+	/* 256KiB: above the one-page floor on any arm64 page size. */
+	vm_enable_dirty_ring(vm, 16384 * sizeof(struct kvm_dirty_gfn));
+
+	ret = hdbss_set(vm, HDBSS_DEFAULT_SIZE);
+	TEST_ASSERT(ret == -1 && errno == EINVAL,
+		    "Setting HDBSS after dirty ring should fail with EINVAL, got ret=%d errno=%d",
+		    ret, errno);
+	pr_info("HDBSS after dirty ring: correctly rejected\n");
+	kvm_vm_free(vm);
+}
+
+/*
+ * Ring mode derives the buffer size from the ring size at vCPU
+ * creation: half the ring's entries, clamped to [SZ_4K, SZ_2M].
+ * A size set by the ioctl before the ring is irrelevant.  Rings
+ * smaller than the clamped size keep the 4KB minimum (the usable
+ * range shrinks via the producer offset, not the size).
+ */
+static void test_ring_derives_size(long ring_entries, u64 derived)
+{
+	struct kvm_vm *vm;
+	long ret;
+
+	vm = vm_create_barebones();
+	vm_enable_dirty_ring(vm, ring_entries * sizeof(struct kvm_dirty_gfn));
+	__vm_vcpu_add(vm, 0);
+	ret = hdbss_vm_query(vm);
+	TEST_ASSERT(ret == (long)derived,
+		    "Ring of %ld entries should derive a %lld byte buffer, got %ld",
+		    ring_entries, (unsigned long long)derived, ret);
+	pr_info("Ring of %ld entries derives a %lld byte buffer\n",
+		ring_entries, (unsigned long long)derived);
+	kvm_vm_free(vm);
+}
+
+static void test_ioctl_superseded_by_ring(void)
+{
+	struct kvm_vm *vm;
+	long ret;
+
+	vm = vm_create_barebones();
+
+	/* A size set before the ring is superseded by the derivation. */
+	TEST_ASSERT_EQ(hdbss_set(vm, SZ_256K), 0);
+	vm_enable_dirty_ring(vm, 8192 * sizeof(struct kvm_dirty_gfn));
+	__vm_vcpu_add(vm, 0);
+	ret = hdbss_vm_query(vm);
+	TEST_ASSERT(ret == (long)SZ_32K,
+		    "Ring of 8192 entries should derive 32K regardless of the prior ioctl setting, got %ld",
+		    ret);
+	pr_info("Prior ioctl setting superseded by ring derivation\n");
+	kvm_vm_free(vm);
+}
+
+int main(void)
+{
+	TEST_REQUIRE(hdbss_supported());
+
+	pr_info("Starting HDBSS ioctl interface tests\n\n");
+
+	test_global_query();
+	test_vm_query_default();
+	test_vm_query_after_set(SZ_16K);
+	test_vm_query_after_set(HDBSS_MAX_SIZE);
+
+	/* The minimum is SZ_4K on any page size. */
+	test_set_valid(HDBSS_MIN_SIZE);
+	test_set_valid(SZ_8K);
+	test_set_valid(SZ_64K);
+	test_set_valid(HDBSS_DEFAULT_SIZE);
+	test_set_valid(HDBSS_MAX_SIZE);
+
+	test_set_invalid(0, EINVAL);
+	test_set_invalid(3, EINVAL);
+	test_set_invalid(HDBSS_MIN_SIZE - 1, EINVAL);
+	test_set_invalid(HDBSS_MIN_SIZE + 1, EINVAL);
+	test_set_invalid(HDBSS_MAX_SIZE * 2, EINVAL);
+
+	test_set_after_vcpu();
+	test_set_after_enable();
+	test_set_repeatable();
+	test_mutex_dirty_ring_then_hdbss();
+
+	/*
+	 * Ring-mode derivation: 1/2 of the ring, clamped.  The ring is
+	 * capped at 1MiB (KVM_DIRTY_RING_MAX_ENTRIES), which bounds the
+	 * derivation at 256K: the SZ_2M clamp leg is reachable only
+	 * through the ioctl.
+	 *
+	 * The tiny-ring cases (the 4KB minimum kept via the producer
+	 * offset) run only on 4K pages: the ring must be at least one
+	 * page, so on 16KB/64KB page systems the smallest legal ring
+	 * already derives at or above the minimum.
+	 */
+	if (getpagesize() == SZ_4K) {
+		test_ring_derives_size(256, SZ_4K);
+		test_ring_derives_size(512, SZ_4K);
+	}
+	test_ring_derives_size(8192, SZ_32K);
+	test_ring_derives_size(65536, SZ_256K);	/* 1MiB ring: the cap */
+	test_ioctl_superseded_by_ring();
+
+	pr_info("\nAll HDBSS ioctl interface tests passed!\n");
+	return 0;
+}
--
2.33.0

