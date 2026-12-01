Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090023;
	b=iCX9xbkLT6pFUrLBiFD4zDbLbE8dVTzKrctXlHDx8m9BKgp6+YnioSzsEezZH+DTZAaJ
	 Eu88qH/HSEgNhjYFJ9RZ9yy0Yhe6zi51FgCHodzQKtpls6HQ//WxgVPt3aCvQz5gO2yvx
	 hq6KpL9roFz5P8jlLRCjgYSQJwFPpQcJUOR9WG5vyLgMp/ng6ZrjP0sHE59vIRdFxBSHU
	 WJUvZdMGHWh045QxW5M8jmTIrFAy1MG5srlBqTzT0fefyKe51kbFSq7Sglf+uu72yCzMd
	 FZwIBFdW8lcDkfpxih35zPxMdjXIqGXu8JnNUMNlSLBZBSOSajKNLxWtr17g293VZQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GTuw5FhnfKgITCbE36ctRGJXrOPJ+LwCHenJyn+0b6I=;
	b=o0eVlIigow4hGPBZWKbkGV6bamMPnIO498CKwkLSpeehBxXaUKk64uDWmk4+TXygnKj3
	 IdQIY4b8/ch9lTaO67fc0gr1gbV7H527crn0Q/AsSliIGEdJGMAyC9gIwkc7iQ+OwyvRZ
	 k8kQYIAUkalrbGWBPgv9pYCpL60UtpB9syUF6KkeASLCi+hi4dLrNlja3dHsWB32nkWIS
	 P5DKj3xXTkMX4tBg3BpaLgSj/NhU8QcfWTB7TBSLkx8x3pAuMPQGNaYDMrWfPaNt/GryC
	 ycfg33nhMW9LXQFGPxpMN1VHOyEYXbDRUvFV6KMTI14JnGiZJTbMyYb/q2mCBp1zsKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pq5GGE23;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180D7606A327
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 01:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 180D7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pq5GGE23
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so115015055e9.3
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 17:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090021; x=1796694821; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GTuw5FhnfKgITCbE36ctRGJXrOPJ+LwCHenJyn+0b6I=;
        b=Pq5GGE233i5uq9+ePB4eJnNBQ3LvXRcZHjRg2mDwpFDzzHrX/+zqLMvq9Haibsi+xq
         xmGDJfW9QZRqYyiIPCwVUQ9FDESdeOXAUtStTrVOkR7nl0v/0mIELpYo27jYiUHT0XOv
         Gfpk+tbQG1Ug8Td40rSyapBWJsu9ijhEYgKhYmkXsyF43qum865ssRwsaVNG3rzTTOfk
         fOeDX5poJ05kZf0I0nEbdluX8oFiaxN6rVRAwLw86cLRWCjXdCB+Eym3MlVP5ZsdT7Qa
         PYelrJfEl8Z2BBGQ/uAZU7n4cFx3SccPYgzHWhVPm8Y/xoahREWpPXs3ugEaruP25iSI
         yLrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090021; x=1796694821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GTuw5FhnfKgITCbE36ctRGJXrOPJ+LwCHenJyn+0b6I=;
        b=p6CzH0i3C3xrnDOmx+0iNqS0gBwhHNGKxfpCMZDRZsmyyXo/w1UDkJaE9pVLgdbsPK
         eSr87OSJgqWH57O+VLQHEKcw7E+OgYRRn/+lGBvppKSkYVnnxxGw7LRYFFHXKEqiuFhY
         74oADbwZ8EbeuouGGgD7r5QHP/3kI6SgdoGiOtyUCvs/F04SkIF+mzNmhPHds9Jpm5+9
         ncRK79XKpws2MP8p3qtivvJmKlGqYAo5MmsQ/0bP6EvFII4Sz5HFZ5ABYXUP/3HJHJs5
         VudzIMPRp96bmXj58GbvRRAZIcOsAjf4cyYJHqJHMz7B8HGHvSzRU04GHsCsLTNs0k+Q
         x4Cw==
X-Forwarded-Encrypted: i=1; AL+hErFcZo0bsyVM5OH5/cLhTlLGqk42GlV0qvHMqptV55NzedBOJ51KJ79doz56p2/FIbzNauqFQUk=@lists.linux.dev
X-Gm-Message-State: APuU4Z8GmjxuSZpcg/poJLYQkvy12+eFr8M6tZL2LFXCxC5n21Rtwu1r
	QEth5Icn9UxkUTLoYlLZoiM+g5wCpYwWCtc6uIPnt75MzXBMj2J4Ix4W
X-Gm-Gg: AZFdTZcWUMJ8AICp96d1PkKDmhLPXwmkGHp0NUU6207oLAXWTEpIE0zmcZ3jM72hKvI
	vB2npNhtfs2nwwdbfr3bBlH9ITz6lgxLdRkRdfsCNy2vWRpjiX3k1cnXmyTHBSXgLx5gZi87wGn
	8Lm/CjopoLLhGl7pJiB8+9rwfCtcom69IFBN8D/mQqqm/qRhOIjyzR5sGjf6q6Cof9bVtZ9m9QR
	rqRLgHxvbRr8VNRY14sMNey6Hmwh4Jkn5CtYlGn8TbKsuNlBgDZzZTbQyh6kAzOYK8J5EMsU4pd
	eTLjjO8SS5MkyovPYUTLlWiH5arWjG9ImxZL67z5OtOXBA2AAqKXftZarZ2RFPCDszH1q9UqjpW
	0cYGEhrqUGPlxdyy7y/jPMTGdEa/z4DjH5hx0NaJyJL/znIHGrIT/yrZJaaBY+vqfmDun6HRwvf
	ecsjRiF7euUBDhfVq16fyBTBAKAj6r8st+UlshFUpEhffcP+TmgCl2bQwgXHeaiUchZOV+AHsCC
	Fbtzrsrq0ScoN+EggCnRg1lDQvjazeuXIlBCW6rJbJ7B9VRe/AkaNaBt3hQNVqqmHzZdv4C99PW
	RMDow6lf37UGcQKNBSVWjSadoP1gM9/BezPRcjU=
X-Received: by 2002:a05:600c:4e0d:b0:4bb:69b2:d3b3 with SMTP id 5b1f17b1804b1-4bb8881eea5mr697423585e9.27.1796090021418;
        Mon, 30 Nov 2026 17:53:41 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:40 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	linux-efi@vger.kernel.org,
	kvmarm@lists.linux.dev
Subject: [RFC PATCH v2 33/43] arm64: Determine THREAD_SIZE at boot time
Date: Tue,  1 Dec 2026 01:52:05 +0000
Message-ID: <20261201015240.1017259-34-ericcurtin17@gmail.com>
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

With vmapped stacks THREAD_SIZE depends on PAGE_SIZE, because stacks are
allocated at page granularity, so the decision cannot be made until the
page size has been selected at boot.

Define THREAD_SHIFT in terms of the runtime PAGE_SHIFT, and add
THREAD_SHIFT_MIN/MAX, THREAD_SIZE_MIN/MAX and THREAD_ALIGN_MAX for code
that needs constants. Also add per page size THREAD_SHIFT_4K/16K/64K for
assembly. The linker script and EFI_KIMG_ALIGN use THREAD_ALIGN_MAX,
IRQ_STACK_SIZE uses THREAD_SIZE_MIN and the EFI runtime stack assertion
checks THREAD_SIZE_MIN.

entry.S needs THREAD_SHIFT as an immediate to check for stack overflow
before any register has been clobbered. With
CONFIG_ARM64_BOOT_TIME_PAGE_SIZE it uses one alternative per page size,
all of which are NOPs until alternatives are patched, so overflow
checking is skipped until the boot CPU has been patched. head.S obtains
the stack size with the new get_task_size macro.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit e8bcfb01d50df36bc8cb0083dae7633fd208b5cd)
---
 arch/arm64/include/asm/assembler.h |  5 ++++
 arch/arm64/include/asm/efi.h       |  2 +-
 arch/arm64/include/asm/memory.h    | 40 ++++++++++++++++++++++++------
 arch/arm64/kernel/efi.c            |  2 +-
 arch/arm64/kernel/entry.S          | 14 ++++++++++-
 arch/arm64/kernel/head.S           |  3 ++-
 arch/arm64/kernel/vmlinux.lds.S    |  4 +--
 arch/arm64/kvm/hyp/nvhe/hyp.lds.S  |  2 +-
 8 files changed, 57 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/include/asm/assembler.h b/arch/arm64/include/asm/assembler.h
index e55c4094a2a5..eac670152123 100644
--- a/arch/arm64/include/asm/assembler.h
+++ b/arch/arm64/include/asm/assembler.h
@@ -902,4 +902,9 @@ alternative_cb_end
 	get_tg0 \val
 	value_for_page_size \val, \val, (~(SZ_4K-1)), (~(SZ_16K-1)), (~(SZ_64K-1))
 	.endm
+
+	.macro	get_task_size, val
+	get_tg0 \val
+	value_for_page_size \val, \val, (1 << THREAD_SHIFT_4K), (1 << THREAD_SHIFT_16K), (1 << THREAD_SHIFT_64K)
+	.endm
 #endif	/* __ASM_ASSEMBLER_H */
diff --git a/arch/arm64/include/asm/efi.h b/arch/arm64/include/asm/efi.h
index e8a9783235cb..3ac0d8fb0677 100644
--- a/arch/arm64/include/asm/efi.h
+++ b/arch/arm64/include/asm/efi.h
@@ -68,7 +68,7 @@ void arch_efi_call_virt_teardown(void);
  * kernel need greater alignment than we require the segments to be padded to.
  */
 #define EFI_KIMG_ALIGN	\
-	(SEGMENT_ALIGN > THREAD_ALIGN ? SEGMENT_ALIGN : THREAD_ALIGN)
+	(SEGMENT_ALIGN > THREAD_ALIGN_MAX ? SEGMENT_ALIGN : THREAD_ALIGN_MAX)
 
 /*
  * On arm64, we have to ensure that the initrd ends up in the linear region,
diff --git a/arch/arm64/include/asm/memory.h b/arch/arm64/include/asm/memory.h
index 05a8efc6810d..716f346bd618 100644
--- a/arch/arm64/include/asm/memory.h
+++ b/arch/arm64/include/asm/memory.h
@@ -112,23 +112,46 @@
 
 #define DIRECT_MAP_PHYSMEM_END	__pa(PAGE_END - 1)
 
-#define MIN_THREAD_SHIFT	(14 + KASAN_THREAD_SHIFT)
+#define IDEAL_THREAD_SHIFT	(14 + KASAN_THREAD_SHIFT)
 
 /*
  * VMAP'd stacks are allocated at page granularity, so we must ensure that such
  * stacks are a multiple of page size.
  */
-#if (MIN_THREAD_SHIFT < PAGE_SHIFT)
-#define THREAD_SHIFT		PAGE_SHIFT
+#define THREAD_SHIFT							\
+	(IDEAL_THREAD_SHIFT < PAGE_SHIFT ? PAGE_SHIFT : IDEAL_THREAD_SHIFT)
+#if (IDEAL_THREAD_SHIFT < PAGE_SHIFT_MIN)
+#define THREAD_SHIFT_MIN	PAGE_SHIFT_MIN
 #else
-#define THREAD_SHIFT		MIN_THREAD_SHIFT
+#define THREAD_SHIFT_MIN	IDEAL_THREAD_SHIFT
 #endif
-
-#if THREAD_SHIFT >= PAGE_SHIFT
-#define THREAD_SIZE_ORDER	(THREAD_SHIFT - PAGE_SHIFT)
+#if (IDEAL_THREAD_SHIFT < PAGE_SHIFT_MAX)
+#define THREAD_SHIFT_MAX	PAGE_SHIFT_MAX
+#else
+#define THREAD_SHIFT_MAX	IDEAL_THREAD_SHIFT
 #endif
+#if (IDEAL_THREAD_SHIFT < ARM64_PAGE_SHIFT_4K)
+#define THREAD_SHIFT_4K		ARM64_PAGE_SHIFT_4K
+#else
+#define THREAD_SHIFT_4K		IDEAL_THREAD_SHIFT
+#endif
+#if (IDEAL_THREAD_SHIFT < ARM64_PAGE_SHIFT_16K)
+#define THREAD_SHIFT_16K	ARM64_PAGE_SHIFT_16K
+#else
+#define THREAD_SHIFT_16K	IDEAL_THREAD_SHIFT
+#endif
+#if (IDEAL_THREAD_SHIFT < ARM64_PAGE_SHIFT_64K)
+#define THREAD_SHIFT_64K	ARM64_PAGE_SHIFT_64K
+#else
+#define THREAD_SHIFT_64K	IDEAL_THREAD_SHIFT
+#endif
+
+#define THREAD_SIZE_ORDER						\
+	(PAGE_SHIFT < THREAD_SHIFT ? THREAD_SHIFT - PAGE_SHIFT : 0)
 
 #define THREAD_SIZE		(UL(1) << THREAD_SHIFT)
+#define THREAD_SIZE_MIN		(UL(1) << THREAD_SHIFT_MIN)
+#define THREAD_SIZE_MAX		(UL(1) << THREAD_SHIFT_MAX)
 
 /*
  * By aligning VMAP'd stacks to 2 * THREAD_SIZE, we can detect overflow by
@@ -136,8 +159,9 @@
  * assembly.
  */
 #define THREAD_ALIGN		(2 * THREAD_SIZE)
+#define THREAD_ALIGN_MAX	(2 * THREAD_SIZE_MAX)
 
-#define IRQ_STACK_SIZE		THREAD_SIZE
+#define IRQ_STACK_SIZE		THREAD_SIZE_MIN
 
 #define OVERFLOW_STACK_SIZE	SZ_4K
 
diff --git a/arch/arm64/kernel/efi.c b/arch/arm64/kernel/efi.c
index 6f34aef3d04e..70967fe828ef 100644
--- a/arch/arm64/kernel/efi.c
+++ b/arch/arm64/kernel/efi.c
@@ -246,7 +246,7 @@ bool efi_runtime_fixup_exception(struct pt_regs *regs, const char *msg)
 }
 
 /* EFI requires 8 KiB of stack space for runtime services */
-static_assert(THREAD_SIZE >= SZ_8K);
+static_assert(THREAD_SIZE_MIN >= SZ_8K);
 
 static int __init arm64_efi_rt_init(void)
 {
diff --git a/arch/arm64/kernel/entry.S b/arch/arm64/kernel/entry.S
index 6c03468ae0dd..4f13e48cb497 100644
--- a/arch/arm64/kernel/entry.S
+++ b/arch/arm64/kernel/entry.S
@@ -62,7 +62,19 @@
 	 */
 	add	sp, sp, x0			// sp' = sp + x0
 	sub	x0, sp, x0			// x0' = sp' - x0 = (sp + x0) - x0 = sp
-	tbnz	x0, #THREAD_SHIFT, 0f
+#ifdef CONFIG_ARM64_BOOT_TIME_PAGE_SIZE
+alternative_if ARM64_USE_PAGE_SIZE_4K
+	tbnz	x0, #THREAD_SHIFT_4K, 0f
+alternative_else_nop_endif
+alternative_if ARM64_USE_PAGE_SIZE_16K
+	tbnz	x0, #THREAD_SHIFT_16K, 0f
+alternative_else_nop_endif
+alternative_if ARM64_USE_PAGE_SIZE_64K
+	tbnz	x0, #THREAD_SHIFT_64K, 0f
+alternative_else_nop_endif
+#else
+	tbnz	x0, #THREAD_SHIFT_MAX, 0f	// THREAD_SHIFT in asm
+#endif
 	sub	x0, sp, x0			// x0'' = sp' - x0' = (sp + x0) - sp = x0
 	sub	sp, sp, x0			// sp'' = sp' - x0 = (sp + x0) - x0 = sp
 	b	el\el\ht\()_\regsize\()_\label
diff --git a/arch/arm64/kernel/head.S b/arch/arm64/kernel/head.S
index 3641e638b31e..6bccecb1be91 100644
--- a/arch/arm64/kernel/head.S
+++ b/arch/arm64/kernel/head.S
@@ -198,7 +198,8 @@ SYM_CODE_END(preserve_boot_args)
 	msr	sp_el0, \tsk
 
 	ldr	\tmp1, [\tsk, #TSK_STACK]
-	add	sp, \tmp1, #THREAD_SIZE
+	get_task_size \tmp2
+	add	sp, \tmp1, \tmp2
 	sub	sp, sp, #PT_REGS_SIZE
 
 	stp	xzr, xzr, [sp, #S_STACKFRAME]
diff --git a/arch/arm64/kernel/vmlinux.lds.S b/arch/arm64/kernel/vmlinux.lds.S
index 31e398bdc983..89a60e07dc52 100644
--- a/arch/arm64/kernel/vmlinux.lds.S
+++ b/arch/arm64/kernel/vmlinux.lds.S
@@ -81,11 +81,11 @@
 #define RO_EXCEPTION_TABLE_ALIGN	4
 #define RUNTIME_DISCARD_EXIT
 
+#include <asm/memory.h>
 #include <asm-generic/vmlinux.lds.h>
 #include <asm/cache.h>
 #include <asm/kernel-pgtable.h>
 #include <asm/kexec.h>
-#include <asm/memory.h>
 #include <asm/page.h>
 
 #include "image.h"
@@ -325,7 +325,7 @@ SECTIONS
 
 	_data = .;
 	_sdata = .;
-	RW_DATA(L1_CACHE_BYTES, PAGE_SIZE_MAX, THREAD_ALIGN)
+	RW_DATA(L1_CACHE_BYTES, PAGE_SIZE_MAX, THREAD_ALIGN_MAX)
 
 	HYPERVISOR_DATA_SECTION
 
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp.lds.S b/arch/arm64/kvm/hyp/nvhe/hyp.lds.S
index 69b8fdbc977e..fc0f543ba76d 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp.lds.S
+++ b/arch/arm64/kvm/hyp/nvhe/hyp.lds.S
@@ -7,9 +7,9 @@
  */
 
 #include <asm/hyp_image.h>
+#include <asm/memory.h>
 #include <asm-generic/vmlinux.lds.h>
 #include <asm/cache.h>
-#include <asm/memory.h>
 
 SECTIONS {
 	HYP_SECTION(.idmap.text)
