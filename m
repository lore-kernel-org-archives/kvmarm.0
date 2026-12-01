Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090042;
	b=rB02Rr5p7hezNyFzqqU5B4RsKoDrqTvpsIcWb6fj5I66+VcQ0RjAZAFMRcG5IkbC1y/P
	 G7kXgVVw+N92mobddfJSqWCZDJgMG/bkCaxFzKaD50HsUD3VTtxlEuFnEgEb4iV0ceTaU
	 lD3sr6EYLmA6ZXt2hnz4Fc5VwEaXv/3Vmwai3fd0oUT+AEKa/7Eg3XH0DQc/A6iySFRBZ
	 pNmejkNgxgIlmLAFHL2UsClJpK4hDgwlvPWVdnbW7U7ubOt410PMqURF5nzlKc6MlHkLr
	 kxZA1SPbLbh8D5GJNHjhqUD9FHqoI5gIwtQ61OPCHU7ASTT++z62+U+rFH278eqJrig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e5/3ej0z4dgh7xxALiaZAkyLSC8ZiqMHYscFr3Az7TE=;
	b=1H1y5ZxwjZM5qkwl23XeEGnQ1cHUR3MI136/4RsI0G4YaM0ZEojmZBnRXwELwVC/tMX1
	 Ua7+wrRJljuUURBYdKyf0XohAGYXRVbalDOIFtqXUeuKiuxnnsd9IAIKm4StUTGKYzWd8
	 grmiDe6h3DHHwEw+H6oI14XsOWPzhA3C6Jpn5nFcv82eRwse+JLPLvM9wPkB1rGhOoBsZ
	 Ij64p+PfEjES552D+zJRmycaI0AlvOP7v3bWuFXJZk+HNJF+yGDvNJAerVGJKRWNuCkzE
	 FPDXfoAaiMzZ2DJRMeTwGSt7YOYl7Do81HKbV2PyjenXocek9s7VjLRDdCmj2/fRy3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATHRN3ed;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E182D606A32D
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 01:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E182D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATHRN3ed
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4b467581b98so104139075e9.0
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 17:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090039; x=1796694839; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e5/3ej0z4dgh7xxALiaZAkyLSC8ZiqMHYscFr3Az7TE=;
        b=ATHRN3edGIY0wdT14Y1Gl28v1V1Y/z/UnXypnvyn7rP3bT4oqxaoK4XcQwPGyxq8RJ
         UdaFScZp9AJ76M6wVsoKaKAr+Z/7ZU3NXZHuEVGsZG3XgV5Ve3uyPeioVker52oigP6D
         kdsPQSVu6x6NA1xAscM2vjmkiZU7E62MzdNCx2wLZxST519L6tpD6pXkNw0a8qTFSvaw
         mu+L8j44o54v7vRAfe458NEcUansGu7hZmxMn3ylk53BUNDNSZAJKcYGVcbf9/eDQLz0
         DXXt7qbXZnEgFVlLGudP1gry23rjap+iDYpg+Ajrd+4UmgZRxSIIaCHBrgeIlQ4eYM/3
         A2uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090039; x=1796694839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e5/3ej0z4dgh7xxALiaZAkyLSC8ZiqMHYscFr3Az7TE=;
        b=elV/cOyOjgj8W917Zr9Tu95JDSf64HlNzO6v0lwj+xkCxR92rKZnRhfc332hbASDqe
         ZG8f/8747WqClrdfKuIPfEzLktKepxzQ3ovb7Pu8pfydoMo7as0cMYNbmmCfBNSXXxqK
         zLvu37bkhQlpA5CPyKKDbCkmiZXvz4SkU3TOapl/FtOHwcJhWDBrNbmOgFEiWsyecDCm
         RhZ1wN2rZzHw8hLv6bUjIB+zOCKMm2wym8W1KedLsg0yUz74DGtMIWAbGQtmWh6vxIl9
         toLVdQ2TcHUP40J37+Dp99noWNlNG1ufcnTpUVyVR4w/0Zkmjq6LEQN7NagbJYwVOTM/
         SmRg==
X-Forwarded-Encrypted: i=1; AL+hErGQQIy+P+7sdcUBZUB/KXCgfmpI8AVV+SoN+K9dlvFQFRbMeIWyUrFaH6zDTOz6Ct0pUn3zXUc=@lists.linux.dev
X-Gm-Message-State: APuU4Z+F9fn2VNY0c5bdTiAtEPd2F/VDpVz9SwDePOZey7asWs/9OH93
	W4G0JiGoKcAlOo8NPSyWKtA0IhYuzppow+/6laxRD2hwHrP2ZAAqxDdE
X-Gm-Gg: AZFdTZexq5YLX0DO1L4FkKeb+EZwQGBzXVnjAhZZ0Q2x12nUJarxc1JeChK23xb9kRV
	KmTagBWgnat8p61NM/VyrEtWCfo7mvY9+qXOmMx0UAIMauz7ik16yVYHRqy34TjwBH+rRz9VQn1
	AxdNTpFbNkAqJD/ezrRRozgTs0AeHvrDwQHufXg1UQ6fNirTVg7TEI3/RaTOI518yOmp2YlFiWh
	HiHRlrCPVjsTx+AR28dfofPzOhAuNKJIxVRq0uQHTTl9gcDmBXVdt1UeJ/+49p1FBWSGz7SxaHi
	k1PtmLmjzQsSsRXtV9Xypk3KGOriRmkW3qD410D1eKvC8evdy+3c24TuWzcuHoM7HwxBnMIvPDA
	vjuDB0ZtB0jEQT3f0Y+I7kjFPp+G7sltWSch4op22AcNlXHDtlWSEom8PlWNMeEUGcRP94FNKkN
	ONEMpX81m06+Q0b/GLJ/JjgfkL0oatn25nomwvQTYkvZUL465wZr1NzQ27WotPCxY7i1XemIH0n
	KK3oYYyDh6XiqAmN5ENNXZxpwQGTaa+nRmDzCA0obFHFdBgPEIlSSHl+J/KTjg2sgRHGof8XzH0
	lLyVLc6l2idHiotFploR2GT/oy4egq0O3GwsRxOC4Dm88e6B/nANqJyYyRU=
X-Received: by 2002:a05:600c:198b:b0:4bb:c483:ecac with SMTP id 5b1f17b1804b1-4bbc483eeb0mr96063055e9.3.1796090039143;
        Mon, 30 Nov 2026 17:53:59 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:58 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Muchun Song <muchun.song@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	linux-doc@vger.kernel.org,
	kvmarm@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-efi@vger.kernel.org
Subject: [RFC PATCH v2 43/43] arm64: Enable boot-time page size selection
Date: Tue,  1 Dec 2026 01:52:15 +0000
Message-ID: <20261201015240.1017259-44-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

Introduce a new Kconfig, ARM64_BOOT_TIME_PAGE_SIZE, which can be
selected instead of a fixed page size. When selected, the page size (4K,
16K or 64K) is chosen at boot with the arm64.pagesize= command line
option, falling back to ARM64_BOOT_TIME_PAGE_SIZE_DEFAULT and then to
the largest size the CPU supports.

PAGE_SHIFT, PxD_SHIFT and the associated macros resolve to the ptg_*
variables, which are set by ptg_init() in early_map_kernel() before the
kernel is mapped. PTRS_PER_PMD, PTRS_PER_PUD and PTRS_PER_P4D, and
pgtable_l3/l4/l5_enabled(), are derived from ptg_pgtable_levels, and
folded levels are handled at run time. The variables are also exported
to the EL2 code via kvm_nvhe_sym() and to the position-independent code
via PI_EXPORT_SYM(). Because they are needed by modules, export them
with EXPORT_SYMBOL(), following powerpc and using the non-GPL variant.

Limitations: only 48-bit VA is supported for now, since more work is
required for LPA2. MMAP_RND_BITS, SECTION_SIZE_BITS and
ARCH_FORCE_MAX_ORDER are configured for the worst case (64K pages); they
could be made boot-time values later. The image header reports an
unspecified page size, and the EFI stub no longer checks for 16K or 64K
support. Add documentation for the new option and the header flag.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 38c7974ea05c55b9583b12510f903a3c64968869)
---
 .../admin-guide/kernel-parameters.txt         | 11 ++++
 Documentation/arch/arm64/booting.rst          |  4 +-
 Documentation/arch/arm64/memory.rst           | 21 ++++++++
 arch/arm64/Kconfig                            | 54 +++++++++++++++++--
 arch/arm64/include/asm/kvm_hyp.h              | 11 ++++
 arch/arm64/include/asm/pgtable-geometry.h     | 22 +++++++-
 arch/arm64/include/asm/pgtable-hwdef.h        |  9 ++--
 arch/arm64/include/asm/pgtable.h              | 10 +++-
 arch/arm64/include/asm/sparsemem.h            |  4 ++
 arch/arm64/kernel/image-vars.h                | 11 ++++
 arch/arm64/kernel/image.h                     |  4 ++
 arch/arm64/kernel/pi/map_kernel.c             | 45 ++++++++++++++++
 arch/arm64/kvm/arm.c                          | 10 ++++
 arch/arm64/kvm/hyp/nvhe/Makefile              |  1 +
 arch/arm64/kvm/hyp/nvhe/pgtable-geometry.c    | 16 ++++++
 arch/arm64/mm/Makefile                        |  1 +
 arch/arm64/mm/pgd.c                           | 10 ++--
 arch/arm64/mm/pgtable-geometry.c              | 32 +++++++++++
 drivers/firmware/efi/libstub/arm64.c          |  3 +-
 19 files changed, 262 insertions(+), 17 deletions(-)
 create mode 100644 arch/arm64/kvm/hyp/nvhe/pgtable-geometry.c
 create mode 100644 arch/arm64/mm/pgtable-geometry.c

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..fce8dbfad329 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -589,6 +589,17 @@ Kernel parameters
 	arm64.nowfxt    [ARM64] Unconditionally disable Wait For Event with
 			Timeout and Wait For Interrupt with Timeout support
 
+	arm64.pagesize=	[ARM64] Select the page size (translation granule)
+			of a kernel built with CONFIG_ARM64_BOOT_TIME_PAGE_SIZE.
+			Format: { 4k | 16k | 64k }
+			If the option is absent, invalid, or names a size that
+			the CPU does not support, the size configured by
+			CONFIG_ARM64_BOOT_TIME_PAGE_SIZE_DEFAULT is used,
+			or the largest size the CPU supports if it does not
+			support that either. Ignored by kernels built for a
+			fixed page size. See
+			Documentation/arch/arm64/memory.rst
+
 	ataflop=	[HW,M68k]
 
 	atkbd.extra=	[HW] Enable extra LEDs and keys on IBM RapidAccess,
diff --git a/Documentation/arch/arm64/booting.rst b/Documentation/arch/arm64/booting.rst
index dae5ff9fae26..2fe72b58b088 100644
--- a/Documentation/arch/arm64/booting.rst
+++ b/Documentation/arch/arm64/booting.rst
@@ -113,7 +113,9 @@ Header notes:
   Bit 0		Kernel endianness.  1 if BE, 0 if LE.
   Bit 1-2	Kernel Page size.
 
-			* 0 - Unspecified.
+			* 0 - Unspecified (always the case for images built
+			  with CONFIG_ARM64_BOOT_TIME_PAGE_SIZE, see
+			  Documentation/arch/arm64/memory.rst).
 			* 1 - 4K
 			* 2 - 16K
 			* 3 - 64K
diff --git a/Documentation/arch/arm64/memory.rst b/Documentation/arch/arm64/memory.rst
index 678fbb418c3a..8207096bc7e7 100644
--- a/Documentation/arch/arm64/memory.rst
+++ b/Documentation/arch/arm64/memory.rst
@@ -33,6 +33,27 @@ ARM64_SPECTRE_V3A is enabled for particular CPUs.
 When using KVM with the Virtualization Host Extensions, no additional
 mappings are created, since the host kernel runs directly in EL2.
 
+Boot-time page size selection
+-----------------------------
+An image built with CONFIG_ARM64_BOOT_TIME_PAGE_SIZE supports all of the 4KB,
+16KB and 64KB page sizes and chooses one at boot with the ``arm64.pagesize=``
+kernel command line option (``4k``, ``16k`` or ``64k``). Kernels built with a
+fixed page size are unaffected. Such an image reports "Unspecified" in the page
+size field of the Image header flags, so a boot loader must not rely on it, and
+it is limited to 48-bit virtual and physical addresses.
+
+The selected granule must be implemented by the CPU (ID_AA64MMFR0_EL1.TGRAN4,
+TGRAN16 and TGRAN64). The kernel checks this itself, and when entered with the
+MMU on (for example from the EFI stub) it switches to the selected granule
+early in boot, so firmware does not need to use the same one. If the option is
+absent, invalid, or names a granule the CPU lacks, the kernel falls back to
+CONFIG_ARM64_BOOT_TIME_PAGE_SIZE_DEFAULT, and then to the largest granule the
+CPU supports. The CPU is parked if it implements none of them.
+
+State that depends on the page size, such as swap, hibernation images and
+kexec handover data, can only be reused by a kernel running with the same
+page size.
+
 52-bit VA support in the kernel
 -------------------------------
 If the ARMv8.2-LVA optional feature is present, and we are running
diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..36dab5543e75 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -110,6 +110,7 @@ config ARM64
 	select BUILDTIME_TABLE_SORT
 	select CLONE_BACKWARDS
 	select COMMON_CLK
+	select CONSTRUCTORS if ARM64_BOOT_TIME_PAGE_SIZE
 	select CPU_PM if (SUSPEND || CPU_IDLE)
 	select CPUMASK_OFFSTACK if NR_CPUS > 256
 	select DCACHE_WORD_ACCESS
@@ -280,12 +281,14 @@ config MMU
 
 config ARM64_CONT_PTE_SHIFT
 	int
+	depends on !ARM64_BOOT_TIME_PAGE_SIZE
 	default 5 if PAGE_SIZE_64KB
 	default 7 if PAGE_SIZE_16KB
 	default 4
 
 config ARM64_CONT_PMD_SHIFT
 	int
+	depends on !ARM64_BOOT_TIME_PAGE_SIZE
 	default 5 if PAGE_SIZE_64KB
 	default 5 if PAGE_SIZE_16KB
 	default 4
@@ -302,10 +305,10 @@ config ARCH_MMAP_RND_BITS_MAX
 	default 24 if ARM64_VA_BITS=39
 	default 27 if ARM64_VA_BITS=42
 	default 30 if ARM64_VA_BITS=47
-	default 29 if (ARM64_VA_BITS=48 || ARM64_VA_BITS=52) && ARM64_64K_PAGES
+	default 29 if (ARM64_VA_BITS=48 || ARM64_VA_BITS=52) && PAGE_SIZE_64KB
 	default 31 if (ARM64_VA_BITS=48 || ARM64_VA_BITS=52) && ARM64_16K_PAGES
 	default 33 if (ARM64_VA_BITS=48 || ARM64_VA_BITS=52)
-	default 14 if ARM64_64K_PAGES
+	default 14 if PAGE_SIZE_64KB
 	default 16 if ARM64_16K_PAGES
 	default 18
 
@@ -318,7 +321,7 @@ config ARCH_MMAP_RND_BITS
 	default 28 if (ARM64_VA_BITS=48 || ARM64_VA_BITS=52)
 
 config ARCH_MMAP_RND_COMPAT_BITS_MIN
-	default 7 if ARM64_64K_PAGES
+	default 7 if PAGE_SIZE_64KB
 	default 9 if ARM64_16K_PAGES
 	default 11
 
@@ -366,6 +369,7 @@ config FIX_EARLYCON_MEM
 
 config PGTABLE_LEVELS
 	int
+	default 4 if ARM64_BOOT_TIME_PAGE_SIZE # Advertise max supported levels
 	default 2 if ARM64_16K_PAGES && ARM64_VA_BITS_36
 	default 2 if ARM64_64K_PAGES && ARM64_VA_BITS_42
 	default 3 if ARM64_64K_PAGES && (ARM64_VA_BITS_48 || ARM64_VA_BITS_52)
@@ -1598,8 +1602,46 @@ config ARM64_64K_PAGES
 	  look-up. AArch32 emulation requires applications compiled
 	  with 64K aligned segments.
 
+config ARM64_BOOT_TIME_PAGE_SIZE
+	bool "Boot-time selection"
+	select ARCH_RUNTIME_PMD_FOLD
+	select HAVE_PAGE_SIZE_64KB # Advertise largest page size to core
+	help
+	  Select desired page size (4KB, 16KB or 64KB) at boot-time via the
+	  kernel command line option "arm64.pagesize=4k", "arm64.pagesize=16k"
+	  or "arm64.pagesize=64k".
+
+	  Limitations: only 48-bit virtual and physical addresses are
+	  supported (no LPA/LPA2), and ARCH_WANT_HUGE_PMD_SHARE and
+	  ARCH_WANTS_THP_SWAP are not enabled.
+
 endchoice
 
+choice
+	prompt "Default page size for boot-time selection"
+	depends on ARM64_BOOT_TIME_PAGE_SIZE
+	default ARM64_BOOT_TIME_PAGE_SIZE_DEFAULT_4K
+	help
+	  Page size to use when "arm64.pagesize=" is not given. If the CPU
+	  does not support it, the largest page size it supports is used.
+
+config ARM64_BOOT_TIME_PAGE_SIZE_DEFAULT_4K
+	bool "4KB"
+
+config ARM64_BOOT_TIME_PAGE_SIZE_DEFAULT_16K
+	bool "16KB"
+
+config ARM64_BOOT_TIME_PAGE_SIZE_DEFAULT_64K
+	bool "64KB"
+
+endchoice
+
+config ARM64_BOOT_TIME_PAGE_SHIFT_DEFAULT
+	int
+	default 16 if ARM64_BOOT_TIME_PAGE_SIZE_DEFAULT_64K
+	default 14 if ARM64_BOOT_TIME_PAGE_SIZE_DEFAULT_16K
+	default 12
+
 choice
 	prompt "Virtual address space size"
 	default ARM64_VA_BITS_52
@@ -1629,6 +1671,7 @@ config ARM64_VA_BITS_48
 
 config ARM64_VA_BITS_52
 	bool "52-bit"
+	depends on !ARM64_BOOT_TIME_PAGE_SIZE
 	help
 	  Enable 52-bit virtual addressing for userspace when explicitly
 	  requested via a hint to mmap(). The kernel will also use 52-bit
@@ -1828,9 +1871,10 @@ config XEN
 # 4K  |       27          |      12      |       15             |         10              |
 # 16K |       27          |      14      |       13             |         11              |
 # 64K |       29          |      16      |       13             |         13              |
+# BOOT|       29          |    16 (max)  |       13             |         13              |
 config ARCH_FORCE_MAX_ORDER
 	int
-	default "13" if ARM64_64K_PAGES
+	default "13" if PAGE_SIZE_64KB
 	default "11" if ARM64_16K_PAGES
 	default "10"
 	help
@@ -1889,7 +1933,7 @@ config ARM64_TAGGED_ADDR_ABI
 
 menuconfig COMPAT
 	bool "Kernel support for 32-bit EL0"
-	depends on ARM64_4K_PAGES || EXPERT
+	depends on ARM64_4K_PAGES || ARM64_BOOT_TIME_PAGE_SIZE || EXPERT
 	select HAVE_UID16
 	select OLD_SIGSUSPEND3
 	select COMPAT_OLD_SIGACTION
diff --git a/arch/arm64/include/asm/kvm_hyp.h b/arch/arm64/include/asm/kvm_hyp.h
index b0e42be3d9ee..1394dc2de129 100644
--- a/arch/arm64/include/asm/kvm_hyp.h
+++ b/arch/arm64/include/asm/kvm_hyp.h
@@ -161,4 +161,15 @@ extern unsigned int kvm_nvhe_sym(kvm_host_sve_max_vl);
 extern unsigned long kvm_nvhe_sym(hyp_nr_cpus);
 extern unsigned int kvm_nvhe_sym(hyp_gicv3_nr_lr);
 
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+extern int kvm_nvhe_sym(ptg_page_shift);
+extern int kvm_nvhe_sym(ptg_pmd_shift);
+extern int kvm_nvhe_sym(ptg_pud_shift);
+extern int kvm_nvhe_sym(ptg_p4d_shift);
+extern int kvm_nvhe_sym(ptg_pgdir_shift);
+extern int kvm_nvhe_sym(ptg_cont_pte_shift);
+extern int kvm_nvhe_sym(ptg_cont_pmd_shift);
+extern int kvm_nvhe_sym(ptg_pgtable_levels);
+#endif /* CONFIG_ARM64_BOOT_TIME_PAGE_SIZE */
+
 #endif /* __ARM64_KVM_HYP_H__ */
diff --git a/arch/arm64/include/asm/pgtable-geometry.h b/arch/arm64/include/asm/pgtable-geometry.h
index 62fe125909c0..18a8c8d499ec 100644
--- a/arch/arm64/include/asm/pgtable-geometry.h
+++ b/arch/arm64/include/asm/pgtable-geometry.h
@@ -6,16 +6,33 @@
 #define ARM64_PAGE_SHIFT_16K	14
 #define ARM64_PAGE_SHIFT_64K	16
 
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+#define PAGE_SHIFT_MIN		ARM64_PAGE_SHIFT_4K
+#define PAGE_SHIFT_MAX		ARM64_PAGE_SHIFT_64K
+#else /* CONFIG_ARM64_BOOT_TIME_PAGE_SIZE */
 #define PAGE_SHIFT_MIN		CONFIG_PAGE_SHIFT
+#define PAGE_SHIFT_MAX		CONFIG_PAGE_SHIFT
+#endif /* CONFIG_ARM64_BOOT_TIME_PAGE_SIZE */
+
 #define PAGE_SIZE_MIN		(_AC(1, UL) << PAGE_SHIFT_MIN)
 #define PAGE_MASK_MIN		(~(PAGE_SIZE_MIN-1))
-
-#define PAGE_SHIFT_MAX		CONFIG_PAGE_SHIFT
 #define PAGE_SIZE_MAX		(_AC(1, UL) << PAGE_SHIFT_MAX)
 #define PAGE_MASK_MAX		(~(PAGE_SIZE_MAX-1))
 
 #include <asm-generic/pgtable-geometry.h>
 
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+#ifndef __ASSEMBLY__
+extern int ptg_page_shift;
+extern int ptg_pmd_shift;
+extern int ptg_pud_shift;
+extern int ptg_p4d_shift;
+extern int ptg_pgdir_shift;
+extern int ptg_cont_pte_shift;
+extern int ptg_cont_pmd_shift;
+extern int ptg_pgtable_levels;
+#endif /* __ASSEMBLY__ */
+#else /* CONFIG_ARM64_BOOT_TIME_PAGE_SIZE */
 #define ptg_page_shift		CONFIG_PAGE_SHIFT
 #define ptg_pmd_shift		ARM64_HW_PGTABLE_LEVEL_SHIFT(2)
 #define ptg_pud_shift		ARM64_HW_PGTABLE_LEVEL_SHIFT(1)
@@ -24,5 +41,6 @@
 #define ptg_cont_pte_shift	(CONFIG_ARM64_CONT_PTE_SHIFT + PAGE_SHIFT)
 #define ptg_cont_pmd_shift	(CONFIG_ARM64_CONT_PMD_SHIFT + PMD_SHIFT)
 #define ptg_pgtable_levels	CONFIG_PGTABLE_LEVELS
+#endif /* CONFIG_ARM64_BOOT_TIME_PAGE_SIZE */
 
 #endif /* ASM_PGTABLE_GEOMETRY_H */
diff --git a/arch/arm64/include/asm/pgtable-hwdef.h b/arch/arm64/include/asm/pgtable-hwdef.h
index 02373c4ea474..21e9c8e76651 100644
--- a/arch/arm64/include/asm/pgtable-hwdef.h
+++ b/arch/arm64/include/asm/pgtable-hwdef.h
@@ -61,7 +61,8 @@
 #define PMD_SHIFT		ptg_pmd_shift
 #define PMD_SIZE		(_AC(1, UL) << PMD_SHIFT)
 #define PMD_MASK		(~(PMD_SIZE-1))
-#define PTRS_PER_PMD		(1 << PTDESC_TABLE_SHIFT)
+#define PTRS_PER_PMD		(ptg_pgtable_levels > 2 ? \
+				 (1 << PTDESC_TABLE_SHIFT) : 1)
 #define MAX_PTRS_PER_PMD	(1 << (PAGE_SHIFT_MAX - PTDESC_ORDER))
 #endif
 
@@ -72,7 +73,8 @@
 #define PUD_SHIFT		ptg_pud_shift
 #define PUD_SIZE		(_AC(1, UL) << PUD_SHIFT)
 #define PUD_MASK		(~(PUD_SIZE-1))
-#define PTRS_PER_PUD		(1 << PTDESC_TABLE_SHIFT)
+#define PTRS_PER_PUD		(ptg_pgtable_levels > 3 ? \
+				 (1 << PTDESC_TABLE_SHIFT) : 1)
 #define MAX_PTRS_PER_PUD	(1 << (PAGE_SHIFT_MAX - PTDESC_ORDER))
 #endif
 
@@ -80,7 +82,8 @@
 #define P4D_SHIFT		ptg_p4d_shift
 #define P4D_SIZE		(_AC(1, UL) << P4D_SHIFT)
 #define P4D_MASK		(~(P4D_SIZE-1))
-#define PTRS_PER_P4D		(1 << PTDESC_TABLE_SHIFT)
+#define PTRS_PER_P4D		(ptg_pgtable_levels > 4 ? \
+				 (1 << PTDESC_TABLE_SHIFT) : 1)
 #define MAX_PTRS_PER_P4D	(1 << (PAGE_SHIFT_MAX - PTDESC_ORDER))
 #endif
 
diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 7cdff90a3b7e..7fd4e6356297 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -822,7 +822,7 @@ static inline unsigned long pmd_page_vaddr(pmd_t pmd)
 
 static __always_inline bool pgtable_l3_enabled(void)
 {
-	return true;
+	return ptg_pgtable_levels > 2;
 }
 
 static inline bool mm_pmd_folded(const struct mm_struct *mm)
@@ -955,6 +955,8 @@ static inline bool pgtable_l3_enabled(void) { return false; }
 
 static __always_inline bool pgtable_l4_enabled(void)
 {
+	if (IS_ENABLED(CONFIG_ARM64_BOOT_TIME_PAGE_SIZE))
+		return ptg_pgtable_levels > 3;
 	if (CONFIG_PGTABLE_LEVELS > 4 || !IS_ENABLED(CONFIG_ARM64_LPA2))
 		return true;
 	if (!alternative_has_cap_likely(ARM64_ALWAYS_BOOT))
@@ -1003,6 +1005,8 @@ static inline pud_t *p4d_to_folded_pud(p4d_t *p4dp, unsigned long addr)
 	/* Ensure that 'p4dp' indexes a page table according to 'addr' */
 	VM_BUG_ON(((addr >> P4D_SHIFT) ^ ((u64)p4dp >> 3)) % PTRS_PER_P4D);
 
+	if (IS_ENABLED(CONFIG_ARM64_BOOT_TIME_PAGE_SIZE))
+		return (pud_t *)p4dp;
 	return (pud_t *)PTR_ALIGN_DOWN(p4dp, PAGE_SIZE) + pud_index(addr);
 }
 
@@ -1082,6 +1086,8 @@ static inline bool pgtable_l4_enabled(void) { return false; }
 
 static __always_inline bool pgtable_l5_enabled(void)
 {
+	if (IS_ENABLED(CONFIG_ARM64_BOOT_TIME_PAGE_SIZE))
+		return ptg_pgtable_levels > 4;
 	if (!alternative_has_cap_likely(ARM64_ALWAYS_BOOT))
 		return vabits_actual == VA_BITS;
 	return alternative_has_cap_unlikely(ARM64_HAS_VA52);
@@ -1128,6 +1134,8 @@ static inline p4d_t *pgd_to_folded_p4d(pgd_t *pgdp, unsigned long addr)
 	/* Ensure that 'pgdp' indexes a page table according to 'addr' */
 	VM_BUG_ON(((addr >> PGDIR_SHIFT) ^ ((u64)pgdp >> 3)) % PTRS_PER_PGD);
 
+	if (IS_ENABLED(CONFIG_ARM64_BOOT_TIME_PAGE_SIZE))
+		return (p4d_t *)pgdp;
 	return (p4d_t *)PTR_ALIGN_DOWN(pgdp, PAGE_SIZE) + p4d_index(addr);
 }
 
diff --git a/arch/arm64/include/asm/sparsemem.h b/arch/arm64/include/asm/sparsemem.h
index 4148f2440831..1e196360ae70 100644
--- a/arch/arm64/include/asm/sparsemem.h
+++ b/arch/arm64/include/asm/sparsemem.h
@@ -20,6 +20,10 @@
  * entries could not be created for vmemmap mappings.
  * 16K follows 4K for simplicity.
  */
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+#define SECTION_SIZE_BITS	29
+#else
 #define SECTION_SIZE_BITS	(PAGE_SIZE == SZ_64K ? 29 : 27)
+#endif
 
 #endif
diff --git a/arch/arm64/kernel/image-vars.h b/arch/arm64/kernel/image-vars.h
index 9c9215847d26..1774f75d0cb7 100644
--- a/arch/arm64/kernel/image-vars.h
+++ b/arch/arm64/kernel/image-vars.h
@@ -46,6 +46,17 @@ PROVIDE(__pi___memcpy			= __pi_memcpy);
 PROVIDE(__pi___memmove			= __pi_memmove);
 PROVIDE(__pi___memset			= __pi_memset);
 
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+PI_EXPORT_SYM(ptg_page_shift);
+PI_EXPORT_SYM(ptg_pmd_shift);
+PI_EXPORT_SYM(ptg_pud_shift);
+PI_EXPORT_SYM(ptg_p4d_shift);
+PI_EXPORT_SYM(ptg_pgdir_shift);
+PI_EXPORT_SYM(ptg_cont_pte_shift);
+PI_EXPORT_SYM(ptg_cont_pmd_shift);
+PI_EXPORT_SYM(ptg_pgtable_levels);
+#endif /* CONFIG_ARM64_BOOT_TIME_PAGE_SIZE */
+
 PI_EXPORT_SYM(id_aa64isar1_override);
 PI_EXPORT_SYM(id_aa64isar2_override);
 PI_EXPORT_SYM(id_aa64mmfr0_override);
diff --git a/arch/arm64/kernel/image.h b/arch/arm64/kernel/image.h
index 5c10ca773363..0cfa5bc5e90f 100644
--- a/arch/arm64/kernel/image.h
+++ b/arch/arm64/kernel/image.h
@@ -33,7 +33,11 @@
 
 #define __HEAD_FLAG_BE		ARM64_IMAGE_FLAG_LE
 
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+#define __HEAD_FLAG_PAGE_SIZE	0
+#else
 #define __HEAD_FLAG_PAGE_SIZE	((PAGE_SHIFT - 10) / 2)
+#endif
 
 #define __HEAD_FLAG_PHYS_BASE	1
 
diff --git a/arch/arm64/kernel/pi/map_kernel.c b/arch/arm64/kernel/pi/map_kernel.c
index 16f12fa8c890..a74a17fbd0bd 100644
--- a/arch/arm64/kernel/pi/map_kernel.c
+++ b/arch/arm64/kernel/pi/map_kernel.c
@@ -260,6 +260,49 @@ static bool __init ng_mappings_allowed(void)
 	return true;
 }
 
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+static void __init ptg_init(int page_shift)
+{
+	ptg_pgtable_levels =
+		__ARM64_HW_PGTABLE_LEVELS(page_shift, CONFIG_ARM64_VA_BITS);
+
+	ptg_pgdir_shift = __ARM64_HW_PGTABLE_LEVEL_SHIFT(page_shift,
+				4 - ptg_pgtable_levels);
+
+	ptg_p4d_shift = ptg_pgtable_levels >= 5 ?
+				__ARM64_HW_PGTABLE_LEVEL_SHIFT(page_shift, 0) :
+				ptg_pgdir_shift;
+
+	ptg_pud_shift = ptg_pgtable_levels >= 4 ?
+				__ARM64_HW_PGTABLE_LEVEL_SHIFT(page_shift, 1) :
+				ptg_pgdir_shift;
+
+	ptg_pmd_shift = ptg_pgtable_levels >= 3 ?
+				__ARM64_HW_PGTABLE_LEVEL_SHIFT(page_shift, 2) :
+				ptg_pgdir_shift;
+
+	ptg_page_shift = page_shift;
+
+	switch (page_shift) {
+	case ARM64_PAGE_SHIFT_64K:
+		ptg_cont_pte_shift = ptg_page_shift + 5;
+		ptg_cont_pmd_shift = ptg_pmd_shift + 5;
+		break;
+	case ARM64_PAGE_SHIFT_16K:
+		ptg_cont_pte_shift = ptg_page_shift + 7;
+		ptg_cont_pmd_shift = ptg_pmd_shift + 5;
+		break;
+	default: /* ARM64_PAGE_SHIFT_4K */
+		ptg_cont_pte_shift = ptg_page_shift + 4;
+		ptg_cont_pmd_shift = ptg_pmd_shift + 4;
+	}
+}
+#else /* CONFIG_ARM64_BOOT_TIME_PAGE_SIZE */
+static inline void ptg_init(int page_shift)
+{
+}
+#endif /* CONFIG_ARM64_BOOT_TIME_PAGE_SIZE */
+
 asmlinkage void __init early_map_kernel(u64 boot_status, phys_addr_t fdt)
 {
 	static char const chosen_str[] __initconst = "/chosen";
@@ -291,6 +334,8 @@ asmlinkage void __init early_map_kernel(u64 boot_status, phys_addr_t fdt)
 	if (!page_shift)
 		page_shift = early_page_shift;
 
+	ptg_init(page_shift);
+
 	if (va_bits > 48) {
 		u64 page_size = early_page_size(page_shift);
 
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index a148e80d0aef..37ccceda65ea 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -2847,6 +2847,16 @@ static void kvm_hyp_init_symbols(void)
 	kvm_nvhe_sym(id_aa64smfr0_el1_sys_val) = read_sanitised_ftr_reg(SYS_ID_AA64SMFR0_EL1);
 	kvm_nvhe_sym(__icache_flags) = __icache_flags;
 	kvm_nvhe_sym(kvm_arm_vmid_bits) = kvm_arm_vmid_bits;
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+	kvm_nvhe_sym(ptg_page_shift) = ptg_page_shift;
+	kvm_nvhe_sym(ptg_pmd_shift) = ptg_pmd_shift;
+	kvm_nvhe_sym(ptg_pud_shift) = ptg_pud_shift;
+	kvm_nvhe_sym(ptg_p4d_shift) = ptg_p4d_shift;
+	kvm_nvhe_sym(ptg_pgdir_shift) = ptg_pgdir_shift;
+	kvm_nvhe_sym(ptg_cont_pte_shift) = ptg_cont_pte_shift;
+	kvm_nvhe_sym(ptg_cont_pmd_shift) = ptg_cont_pmd_shift;
+	kvm_nvhe_sym(ptg_pgtable_levels) = ptg_pgtable_levels;
+#endif /* CONFIG_ARM64_BOOT_TIME_PAGE_SIZE */
 
 	kvm_nvhe_sym(spectre_v2_state) = arm64_get_spectre_v2_state();
 	kvm_nvhe_sym(spectre_v4_state) = arm64_get_spectre_v4_state();
diff --git a/arch/arm64/kvm/hyp/nvhe/Makefile b/arch/arm64/kvm/hyp/nvhe/Makefile
index 56a7e2c05f73..af36e8ef2006 100644
--- a/arch/arm64/kvm/hyp/nvhe/Makefile
+++ b/arch/arm64/kvm/hyp/nvhe/Makefile
@@ -28,6 +28,7 @@ hyp-obj-y := timer-sr.o sysreg-sr.o debug-sr.o switch.o tlb.o hyp-init.o host.o
 hyp-obj-y += ../vgic-v3-sr.o ../aarch32.o ../vgic-v2-cpuif-proxy.o ../entry.o \
 	 ../hyp-entry.o ../exception.o ../pgtable.o ../vgic-v5-sr.o
 hyp-obj-y += ../../../kernel/smccc-call.o
+hyp-obj-$(CONFIG_ARM64_BOOT_TIME_PAGE_SIZE) += pgtable-geometry.o
 hyp-obj-$(CONFIG_LIST_HARDENED) += list_debug.o
 hyp-obj-$(CONFIG_NVHE_EL2_TRACING) += clock.o trace.o events.o
 hyp-obj-y += $(lib-objs)
diff --git a/arch/arm64/kvm/hyp/nvhe/pgtable-geometry.c b/arch/arm64/kvm/hyp/nvhe/pgtable-geometry.c
new file mode 100644
index 000000000000..17f807450a31
--- /dev/null
+++ b/arch/arm64/kvm/hyp/nvhe/pgtable-geometry.c
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2024 ARM Ltd.
+ */
+
+#include <linux/cache.h>
+#include <asm/pgtable-geometry.h>
+
+int ptg_page_shift __ro_after_init;
+int ptg_pmd_shift __ro_after_init;
+int ptg_pud_shift __ro_after_init;
+int ptg_p4d_shift __ro_after_init;
+int ptg_pgdir_shift __ro_after_init;
+int ptg_cont_pte_shift __ro_after_init;
+int ptg_cont_pmd_shift __ro_after_init;
+int ptg_pgtable_levels __ro_after_init;
diff --git a/arch/arm64/mm/Makefile b/arch/arm64/mm/Makefile
index c26489cf96cd..160ef2da4629 100644
--- a/arch/arm64/mm/Makefile
+++ b/arch/arm64/mm/Makefile
@@ -3,6 +3,7 @@ obj-y				:= dma-mapping.o extable.o fault.o init.o \
 				   cache.o copypage.o flush.o \
 				   ioremap.o mmap.o pgd.o mem_encrypt.o mmu.o \
 				   context.o proc.o pageattr.o fixmap.o
+obj-$(CONFIG_ARM64_BOOT_TIME_PAGE_SIZE) += pgtable-geometry.o
 obj-$(CONFIG_ARM64_CONTPTE)	+= contpte.o
 obj-$(CONFIG_HUGETLB_PAGE)	+= hugetlbpage.o
 obj-$(CONFIG_PTDUMP)		+= ptdump.o
diff --git a/arch/arm64/mm/pgd.c b/arch/arm64/mm/pgd.c
index 5d40ce1eab3f..072e1b821b2a 100644
--- a/arch/arm64/mm/pgd.c
+++ b/arch/arm64/mm/pgd.c
@@ -21,10 +21,12 @@ static bool pgdir_is_page_size(void)
 {
 	if (PGD_SIZE == PAGE_SIZE)
 		return true;
-	if (CONFIG_PGTABLE_LEVELS == 4)
-		return !pgtable_l4_enabled();
-	if (CONFIG_PGTABLE_LEVELS == 5)
-		return !pgtable_l5_enabled();
+	if (!IS_ENABLED(CONFIG_ARM64_BOOT_TIME_PAGE_SIZE)) {
+		if (CONFIG_PGTABLE_LEVELS == 4)
+			return !pgtable_l4_enabled();
+		if (CONFIG_PGTABLE_LEVELS == 5)
+			return !pgtable_l5_enabled();
+	}
 	return false;
 }
 
diff --git a/arch/arm64/mm/pgtable-geometry.c b/arch/arm64/mm/pgtable-geometry.c
new file mode 100644
index 000000000000..645b722ced55
--- /dev/null
+++ b/arch/arm64/mm/pgtable-geometry.c
@@ -0,0 +1,32 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2024 ARM Ltd.
+ */
+
+#include <linux/cache.h>
+#include <asm/pgtable-geometry.h>
+
+/*
+ * TODO: These should be __ro_after_init, but we need to write to them from the
+ * pi code where they are mapped in the early page table as read-only.
+ * __ro_after_init doesn't become writable until later when the swapper pgtable
+ * is fully set up. We should update the early page table to map __ro_after_init
+ * as read-write.
+ */
+
+int ptg_page_shift __read_mostly;
+EXPORT_SYMBOL(ptg_page_shift);
+int ptg_pmd_shift __read_mostly;
+EXPORT_SYMBOL(ptg_pmd_shift);
+int ptg_pud_shift __read_mostly;
+EXPORT_SYMBOL(ptg_pud_shift);
+int ptg_p4d_shift __read_mostly;
+EXPORT_SYMBOL(ptg_p4d_shift);
+int ptg_pgdir_shift __read_mostly;
+EXPORT_SYMBOL(ptg_pgdir_shift);
+int ptg_cont_pte_shift __read_mostly;
+EXPORT_SYMBOL(ptg_cont_pte_shift);
+int ptg_cont_pmd_shift __read_mostly;
+EXPORT_SYMBOL(ptg_cont_pmd_shift);
+int ptg_pgtable_levels __read_mostly;
+EXPORT_SYMBOL(ptg_pgtable_levels);
diff --git a/drivers/firmware/efi/libstub/arm64.c b/drivers/firmware/efi/libstub/arm64.c
index d35c6dd76601..b50674fcf40d 100644
--- a/drivers/firmware/efi/libstub/arm64.c
+++ b/drivers/firmware/efi/libstub/arm64.c
@@ -68,7 +68,8 @@ efi_status_t check_platform_features(void)
 		efi_novamap = true;
 
 	/* UEFI mandates support for 4 KB granularity, no need to check */
-	if (IS_ENABLED(CONFIG_ARM64_4K_PAGES))
+	if (IS_ENABLED(CONFIG_ARM64_4K_PAGES) ||
+	    IS_ENABLED(CONFIG_ARM64_BOOT_TIME_PAGE_SIZE))
 		return EFI_SUCCESS;
 
 	tg = (read_cpuid(ID_AA64MMFR0_EL1) >> ID_AA64MMFR0_EL1_TGRAN_SHIFT) & 0xf;
