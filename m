Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996713;
	b=rEY2WiHCOH7iDQgdlAk6TLBrs+zkcoYdKSPAmtMA502Lz5+ji5wVZ8cFH6xPzX5zT0FQ
	 11Vg38h6ll3Yi0QysYbp6V/8I474QJm150Yf3EWrHaY0RQD94AMOtQzfnwT1iy6k2qk1p
	 LjvzpbwDIbuQNxMK4DrArUfvA4Afgxe1Dwg57TsJ4rjnMYH6GQe13eHYE2TDIXymbNzyV
	 sGj8D5K4gzdJ5brbA4fkVD3lgm3z9TQWLHpHb5Za8gMfNf/pl6Y8xdhEnKrcjCcLiW3yX
	 eTkk8fvG3lRyLKHlXDk2lxB+lAshhRolUv5UqSmDrk4Vm/hWYrWsQQUL8o+g8q9tSpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996713;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=jeMjUUiRD60ss3CELdf1Juvj7FZcVxqhh1KxFZCafSQ=;
	b=0FCMaFmSz4rCA/h345YsDO4JoZXR2K2zygUXdMKBMmmmQbCZ88vPRPNtYn+uOc6pB8Za
	 Em6w3vk0L3O7dKkcOVQZGj6kuwrTP0Oa7GVmtXAMz8aOZ73k2IXnlOq9aMQzNO1MDPJL8
	 6fCmQh9XnZUbtfNpEwhgQ/UMCQulAtb7fqR/PGCn8Gw1xXBOL8RA094nLsOeVM2DCqLXl
	 39pp+z/3ilWve1nkrk2jSEUoh02yLz0VVx8Ru9ObDxYsvW8vdIoX/lsN+HmWDxt1zIM88
	 ByvqcI18bTIv436jlnMU5r+T2pgqLGUIZQXoBHDP1lScasCQGOoRj4gsgmjp3Bd188A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="QdG/uOPD";
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0392C606A336
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0392C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=QdG/uOPD
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=jeMjUUiRD60ss3CELdf1Juvj7FZcVxqhh1KxFZCafSQ=;
	b=QdG/uOPDrfJgniM59TVeYm0mLDAECUNTFwouM6tHgFCjhhz5uzaNc6KOkH8uHgZ3eOt9D3ji9
	7b/6TzcXwBdXjrA7SgnECeD1dH3zMca0V0JHiRbSMkxKXH3b3R01EFrsKjojuK2Nj5QXOS2OKD7
	+gcdbi0D9u28w1s4rLtp/Tk=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYy6Z98z1prM0;
	Wed, 23 Dec 2026 11:30:14 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 431014056E;
	Wed, 23 Dec 2026 11:31:51 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:49 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 49/86] KVM: arm64: Add CONFIG_KVM_PVM to reserve the last TTBR1 PGD entry
Date: Wed, 23 Dec 2026 11:28:57 +0800
Message-ID: <20261223032939.2588-50-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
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
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)

PVM needs the last entry of a shadow TTBR1 root for guest kernel
mappings while keeping the host kernel mapped in the same root. With
4 KiB pages and a 48-bit VA, that entry covers the highest 512 GiB.
The host vmemmap, PCI I/O and fixmap regions overlap this window, so
installing the guest entry would displace host mappings.

Add KVM_PVM to reserve the window at build time. Move those host
regions below it and define the PVM mode key only for kernels with
the reservation. The layout applies even when PVM is inactive.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 Documentation/arch/arm64/memory.rst | 13 +++++++++++++
 arch/arm64/include/asm/memory.h     | 14 ++++++++++++--
 arch/arm64/include/asm/virt.h       |  8 +++++++-
 arch/arm64/kvm/Kconfig              | 10 ++++++++++
 arch/arm64/kvm/pvm/pvm.c            |  2 ++
 5 files changed, 44 insertions(+), 3 deletions(-)

diff --git a/Documentation/arch/arm64/memory.rst b/Documentation/arch/arm64/memory.rst
index 678fbb418c3a..38d13e295479 100644
--- a/Documentation/arch/arm64/memory.rst
+++ b/Documentation/arch/arm64/memory.rst
@@ -98,3 +98,16 @@ from a 52-bit space by enabling the following kernel config options:
 
 Note that this option is only intended for debugging applications
 and should not be used in production.
+
+PVM virtual address reservation
+-------------------------------
+
+With CONFIG_KVM_PVM, a 4 KiB, 48-bit VA kernel reserves the highest 512 GiB
+of its TTBR1 address space, starting at 0xffffff8000000000, for PVM guest
+kernel mappings. The vmemmap, PCI I/O and fixmap regions move down by
+512 GiB; their sizes and relative positions remain unchanged. The vmalloc
+limit follows the relocated vmemmap. The linear map and kernel image
+placement remain unchanged.
+
+This reservation applies to the configured kernel even if PVM is not selected
+at boot. Kernels built without CONFIG_KVM_PVM retain the ordinary layout.
diff --git a/arch/arm64/include/asm/memory.h b/arch/arm64/include/asm/memory.h
index a2b7a33966ff..9f76f0037c06 100644
--- a/arch/arm64/include/asm/memory.h
+++ b/arch/arm64/include/asm/memory.h
@@ -47,11 +47,21 @@
 #define MODULES_END		(MODULES_VADDR + MODULES_VSIZE)
 #define MODULES_VADDR		(_PAGE_END(VA_BITS_MIN))
 #define MODULES_VSIZE		(SZ_2G)
+/*
+ * PVM installs guest kernel mappings in the highest 512 GiB of TTBR1.
+ * Keep host mappings out of that window, including the fixmap aliases.
+ */
+#ifdef CONFIG_KVM_PVM
+#define KERNEL_VA_END		(-(UL(1) << 39))
+#else
+#define KERNEL_VA_END		(0UL)
+#endif
+
 #define VMEMMAP_START		(VMEMMAP_END - VMEMMAP_SIZE)
-#define VMEMMAP_END		(-UL(SZ_1G))
+#define VMEMMAP_END		(KERNEL_VA_END - SZ_1G)
 #define PCI_IO_START		(VMEMMAP_END + SZ_8M)
 #define PCI_IO_END		(PCI_IO_START + PCI_IO_SIZE)
-#define FIXADDR_TOP		(-UL(SZ_8M))
+#define FIXADDR_TOP		(KERNEL_VA_END - SZ_8M)
 
 #if VA_BITS > 48
 #ifdef CONFIG_ARM64_16K_PAGES
diff --git a/arch/arm64/include/asm/virt.h b/arch/arm64/include/asm/virt.h
index 9631fd16662c..e439c1717e6f 100644
--- a/arch/arm64/include/asm/virt.h
+++ b/arch/arm64/include/asm/virt.h
@@ -176,12 +176,18 @@ static inline bool is_hyp_nvhe(void)
 	return is_hyp_mode_available() && !is_kernel_in_hyp_mode();
 }
 
+static inline bool kvm_pvm_is_configured(void)
+{
+	return IS_ENABLED(CONFIG_KVM_PVM);
+}
+
 static __always_inline bool is_pvm_mode(void)
 {
 	if (is_nvhe_hyp_code())
 		return false;
 
-	return static_branch_likely(&kvm_pvm_is_available);
+	return kvm_pvm_is_configured() &&
+	       static_branch_likely(&kvm_pvm_is_available);
 }
 
 #endif /* __ASSEMBLER__ */
diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
index cecea0820e52..03f671b9e6d1 100644
--- a/arch/arm64/kvm/Kconfig
+++ b/arch/arm64/kvm/Kconfig
@@ -41,6 +41,16 @@ menuconfig KVM
 
 if KVM
 
+config KVM_PVM
+	bool "Software virtualization without EL2"
+	depends on ARM64_4K_PAGES && ARM64_VA_BITS_48
+	help
+	  Allow KVM to run guests on an EL1 host without usable EL2.
+	  Reserve the highest 512 GiB of kernel virtual address space for
+	  guest kernel mappings.
+
+	  Say N if unsure.
+
 config PTDUMP_STAGE2_DEBUGFS
 	bool "Present the stage-2 pagetables to debugfs"
 	depends on DEBUG_KERNEL
diff --git a/arch/arm64/kvm/pvm/pvm.c b/arch/arm64/kvm/pvm/pvm.c
index 302b20b2ff58..dd505a2d8381 100644
--- a/arch/arm64/kvm/pvm/pvm.c
+++ b/arch/arm64/kvm/pvm/pvm.c
@@ -8,4 +8,6 @@
 
 #include <asm/virt.h>
 
+#ifdef CONFIG_KVM_PVM
 DEFINE_STATIC_KEY_FALSE(kvm_pvm_is_available);
+#endif
