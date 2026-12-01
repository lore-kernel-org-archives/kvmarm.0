Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090034;
	b=sz3qJxNre9VVIihfNQQSXjGBr96UHsu/35c9yTXqY2/jZIKdXb+6SY3wC+5fSpuDpiK8
	 RobD6BEo5FNFT9rjCnw2rHSsxC/R+IV3IQgEiFDdJYuNlG+DbxUfVdQNPquGG6VtnuPWt
	 Jo5SDSPEM2fZeTprFz2ZPpOyt9gWQvkc1M+t5nFAiHpbCy/PWQdc1p9VEYc2ZknjS25ry
	 8FK2veipZyl341TH6pPoSp/9IbqWVRGW+vy1wZJ7c+KXfmHQwQXdjwigcBI1YfTtq/UGX
	 AfDaB57y4MSBfHbFOEfBgP4zC08ZFDJfQMiDjs086dXEBMp3+7L1prgvcfxX5y6qmNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ViN+9BdKAaTePfX33ImIT9iNy1zcNGVXTX4BeO+X0zA=;
	b=UQi2cLo8Mxz9149ucqxbdlpLzyWHEoK1/1vwwacH451JKJY70edI3aFyOkdwOQqkGwXH
	 PqTuUHOP7OcDHiCFGAlj4uf8XhIxpDyayPVhlwosmBMn2KSulLlqH4ksU9uwXk8Dyrcd7
	 ViH1nSlP3f95MPRsxCwl8ktp7RW8uU66kdXZTVS1LU6qg6Dl7bOty6l2FoAQPbyEWhlZb
	 IFODEmSVgegXLdHES16KBoxosCVwrCzMpiNMNcPxYkuRumV7T1ZbZrL1IMIfoBEGlr7ZU
	 6PTDMp1G6npKgCtuwvEdtY7SHfKQbDAgmtWTahd7ZqjDcsOqnePI2uX/nVtT3ptZaTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jw0dICxP;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B724606A32C
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 01:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B724606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jw0dICxP
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so142494405e9.1
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 17:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090032; x=1796694832; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ViN+9BdKAaTePfX33ImIT9iNy1zcNGVXTX4BeO+X0zA=;
        b=Jw0dICxPq2Lrt7ikdjqKUZzSyE79sYfSl/oYfmIEwWiDD9UNRG3kW+t4dlWixCtKhF
         kSJ67bbPj+67YK5Y6HaUmQYqfcHZqXDepdXAsWO8BxJq9ZCiuZLfZW1wkEVi43UsuxTP
         tcP3TxOd9o5hFNXMoy8Wjp/+5ir8HfdqT7zoyY9CQQJBlcmL2kg4kwYbn7JOsiT3G1sa
         uDgxJmH+KKDQFOvKj9CVHYlK296mJDzZ2SVZObL6DibylVsoru615gS3ZB2n28Lm4Hgm
         L05SK0KSrD9r+eOBrSRaBCs6G379c2I2JQC0UWblnTjlCF0YSWhO8hR2B1hnhR5AYZWH
         ZsbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090032; x=1796694832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ViN+9BdKAaTePfX33ImIT9iNy1zcNGVXTX4BeO+X0zA=;
        b=LgiooC+16NXzteFi8gCGSSbXqBeVOneQjt+nNCMvY1c9idr3PhbUrnlXnXk1qhMATh
         S+FntHacLJITlBw+kINOqjxOCB21wqGs3OKt7AGjI/bkWsxkOLPL+8uy9agEy/K+wrYS
         CXlWwZghV0nZ46gthGUCLk2rIhIXmaexNdY/CgWSLVoYQimn2FhQuTDY+1Ev9mtaRhzP
         DvlKzsqaxBZJXshNB7H23Rj4wSSH4Ft99PCvTJ2CMMwfPoFds0ZxbIcuJmPm8AD8UG7W
         Hbh+NQfNAdn2c/3rpdX+7gGLmVPq0WCS5jgYX86ImMGBb4JR8MVBlfdNEKj5bsQ9aVz4
         E2qQ==
X-Forwarded-Encrypted: i=1; AL+hErHNvkAf/awIY30lKiXqncAIgedYuWl1i7ui+Q3P84sa/a6xHFY+O2JQLWKtQLTX1GpQvyvdWeU=@lists.linux.dev
X-Gm-Message-State: APuU4Z+SD7/0dNQGY7Ond9QUas2TfnzaTOc4l+gnh69Mi6V3orscy+on
	Yd7fBIf3GLvaJ5Oh58Sa8keyqr74WgHwJc5kARWJu2auQFSeKoOwfVK/
X-Gm-Gg: AZFdTZfFGHdnmHl921NvMI1Rgp2u+irxOubBqrA8vp0jV2HU+kRV27alA0CVdvSM8jG
	A+sb07gi1P3cUqGlkZqOqltvatN41EJBNv9+I8ZF8rqXVJetZtlyl21Lw9DURsajJcwJWx9DY1s
	vrK3Jel0rLNkiNSm5w3mpZkF1ev0PM3Kw4YHdn4FyaWfFPpeUYgVt9Svpjm2mDJN/wu6gYrRLSj
	qe7M9/eORRLAN1QQxfsSOFo99La0Wl6iqHSyUfKki7VnjNsItYLvsMAwrVGMamgQNYmfoo4JO/O
	//Dq4eZfk8BGM2zjZd7s5jmDTc6RDJ5sbrOZZAuRqFMgvE5OGPGzRr31BXfo/rp+0esJEDZvyUX
	+8rxZx572VSIKgY8l8tvI+2SE9UTgIgadEZAzJOqvu2KKNwk6Czwrf3Cd3+FUZAxW/Qrhl672mw
	uwgvTqpj8pG0tfWvbIzLGo/Ywoon+kFUrlmK7wiNIeB9LZaONyOTbAHlRuVrmD2uCzCI8kOlrl4
	AdJ2llUq7qC4SAwU+Xf/O7vyhWOMoSag/x2FVAUTVXNGeh+RHapRpEnMXOgcmlHaEt/l10wS0en
	R0Kf3dNa8wsqrLrgxT8EfCYue0sE5jZKriPkKxAvL6JWKgKJNjqcBpfvP2cb
X-Received: by 2002:a05:600c:1d09:b0:4bb:66fd:ad68 with SMTP id 5b1f17b1804b1-4bb888160cdmr760082695e9.14.1796090032395;
        Mon, 30 Nov 2026 17:53:52 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:51 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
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
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	kvmarm@lists.linux.dev,
	kasan-dev@googlegroups.com
Subject: [RFC PATCH v2 40/43] arm64: Size kasan and pKVM stacktrace arrays for PAGE_SIZE_MAX
Date: Tue,  1 Dec 2026 01:52:12 +0000
Message-ID: <20261201015240.1017259-41-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With boot-time page size selection, PAGE_SIZE and the page table
geometry derived from it are not compile-time constants, so they cannot
size static objects or appear in preprocessor conditionals.

Size the static page tables used by KASAN early init (tmp_pg_dir, the
early pte table and pud[2]) with the MAX_PTRS_PER_*() limits and align
them to PAGE_SIZE_MAX. Size the pKVM stacktrace per-CPU buffer from the
new NVHE_STACK_SIZE_MAX and NVHE_STACKTRACE_SIZE_MAX, which are based on
PAGE_SHIFT_MAX; the old NVHE_STACKTRACE_SIZE has no remaining user and
is replaced. The BUILD_BUG_ON()s in kasan_early_init() that depend on
the page size become BUILD_BUG_ON_FIXED_PAGE_SIZE(), which stays a
build-time check when the page size is fixed and is a run-time check
otherwise.

Also build arm64 with -Werror=undef when boot-time page size selection
is enabled. A page size that is a variable and is used in #if silently
evaluates to 0, so turn such uses into build errors.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 262118da104c7ff1a670fc0f51e7e37237cdaa75)
---
 arch/arm64/Makefile                      |  5 +++++
 arch/arm64/include/asm/memory.h          |  4 +++-
 arch/arm64/include/asm/stacktrace/nvhe.h |  2 +-
 arch/arm64/kvm/hyp/nvhe/stacktrace.c     |  3 ++-
 arch/arm64/mm/kasan_init.c               | 17 +++++++++++------
 5 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/Makefile b/arch/arm64/Makefile
index ed28f94be428..d1be87f08fbd 100644
--- a/arch/arm64/Makefile
+++ b/arch/arm64/Makefile
@@ -57,6 +57,11 @@ endif
 KBUILD_CFLAGS	+= $(call cc-option,-mabi=lp64)
 KBUILD_AFLAGS	+= $(call cc-option,-mabi=lp64)
 
+# PAGE_SIZE and friends are variables; in #if they would silently evaluate to 0
+ifeq ($(CONFIG_ARM64_BOOT_TIME_PAGE_SIZE),y)
+KBUILD_CFLAGS	+= -Werror=undef
+endif
+
 # Avoid generating .eh_frame* sections.
 ifneq ($(CONFIG_UNWIND_TABLES),y)
 KBUILD_CFLAGS	+= -fno-asynchronous-unwind-tables -fno-unwind-tables
diff --git a/arch/arm64/include/asm/memory.h b/arch/arm64/include/asm/memory.h
index 716f346bd618..476ee4addfc2 100644
--- a/arch/arm64/include/asm/memory.h
+++ b/arch/arm64/include/asm/memory.h
@@ -167,6 +167,7 @@
 
 #define NVHE_STACK_SHIFT       PAGE_SHIFT
 #define NVHE_STACK_SIZE        (UL(1) << NVHE_STACK_SHIFT)
+#define NVHE_STACK_SIZE_MAX    (UL(1) << PAGE_SHIFT_MAX)
 
 /*
  * With the minimum frame size of [x29, x30], exactly half the combined
@@ -174,7 +175,8 @@
  * save the unwinded stacktrace; plus an additional entry to delimit the
  * end.
  */
-#define NVHE_STACKTRACE_SIZE	((OVERFLOW_STACK_SIZE + NVHE_STACK_SIZE) / 2 + sizeof(long))
+#define NVHE_STACKTRACE_SIZE_MAX \
+	((OVERFLOW_STACK_SIZE + NVHE_STACK_SIZE_MAX) / 2 + sizeof(long))
 
 /*
  * Alignment of kernel segments (e.g. .text, .data).
diff --git a/arch/arm64/include/asm/stacktrace/nvhe.h b/arch/arm64/include/asm/stacktrace/nvhe.h
index a631a577cbe5..5aa035707481 100644
--- a/arch/arm64/include/asm/stacktrace/nvhe.h
+++ b/arch/arm64/include/asm/stacktrace/nvhe.h
@@ -41,7 +41,7 @@ DECLARE_KVM_NVHE_PER_CPU(unsigned long [OVERFLOW_STACK_SIZE/sizeof(long)], overf
 DECLARE_KVM_NVHE_PER_CPU(struct kvm_nvhe_stacktrace_info, kvm_stacktrace_info);
 
 #ifdef CONFIG_PKVM_STACKTRACE
-DECLARE_KVM_NVHE_PER_CPU(unsigned long [NVHE_STACKTRACE_SIZE/sizeof(long)],
+DECLARE_KVM_NVHE_PER_CPU(unsigned long [NVHE_STACKTRACE_SIZE_MAX/sizeof(long)],
 			 pkvm_stacktrace);
 #endif
 
diff --git a/arch/arm64/kvm/hyp/nvhe/stacktrace.c b/arch/arm64/kvm/hyp/nvhe/stacktrace.c
index 11fadbebbf1d..dff23678e48c 100644
--- a/arch/arm64/kvm/hyp/nvhe/stacktrace.c
+++ b/arch/arm64/kvm/hyp/nvhe/stacktrace.c
@@ -36,7 +36,8 @@ static void hyp_prepare_backtrace(unsigned long fp, unsigned long pc)
 }
 
 #ifdef CONFIG_PKVM_STACKTRACE
-DEFINE_PER_CPU(unsigned long [NVHE_STACKTRACE_SIZE/sizeof(long)], pkvm_stacktrace);
+DEFINE_PER_CPU(unsigned long [NVHE_STACKTRACE_SIZE_MAX/sizeof(long)],
+	       pkvm_stacktrace);
 
 static struct stack_info stackinfo_get_overflow(void)
 {
diff --git a/arch/arm64/mm/kasan_init.c b/arch/arm64/mm/kasan_init.c
index 638882f90ad5..1390884c71bf 100644
--- a/arch/arm64/mm/kasan_init.c
+++ b/arch/arm64/mm/kasan_init.c
@@ -23,7 +23,8 @@
 
 #if defined(CONFIG_KASAN_GENERIC) || defined(CONFIG_KASAN_SW_TAGS)
 
-static pgd_t tmp_pg_dir[PTRS_PER_PTE] __initdata __aligned(PAGE_SIZE);
+static pgd_t tmp_pg_dir[MAX_PTRS_PER_PTE] __initdata
+	__aligned(PAGE_SIZE_MAX);
 
 /*
  * The p*d_populate functions call virt_to_phys implicitly so they can't be used
@@ -200,9 +201,12 @@ asmlinkage void __init kasan_early_init(void)
 {
 	BUILD_BUG_ON(KASAN_SHADOW_OFFSET !=
 		KASAN_SHADOW_END - (1UL << (64 - KASAN_SHADOW_SCALE_SHIFT)));
-	BUILD_BUG_ON(!IS_ALIGNED(_KASAN_SHADOW_START(VA_BITS), SHADOW_ALIGN));
-	BUILD_BUG_ON(!IS_ALIGNED(_KASAN_SHADOW_START(VA_BITS_MIN), SHADOW_ALIGN));
-	BUILD_BUG_ON(!IS_ALIGNED(KASAN_SHADOW_END, SHADOW_ALIGN));
+	BUILD_BUG_ON_FIXED_PAGE_SIZE(
+		!IS_ALIGNED(_KASAN_SHADOW_START(VA_BITS), SHADOW_ALIGN));
+	BUILD_BUG_ON_FIXED_PAGE_SIZE(
+		!IS_ALIGNED(_KASAN_SHADOW_START(VA_BITS_MIN), SHADOW_ALIGN));
+	BUILD_BUG_ON_FIXED_PAGE_SIZE(
+		!IS_ALIGNED(KASAN_SHADOW_END, SHADOW_ALIGN));
 
 	if (!root_level_aligned(KASAN_SHADOW_START)) {
 		/*
@@ -214,7 +218,7 @@ asmlinkage void __init kasan_early_init(void)
 		 * shadow pud_t[]/p4d_t[], which could end up getting corrupted
 		 * when the linear region is mapped.
 		 */
-		static pte_t tbl[PTRS_PER_PTE] __bss_pgtbl;
+		static pte_t tbl[MAX_PTRS_PER_PTE] __bss_pgtbl;
 		pgd_t *pgdp = pgd_offset_k(KASAN_SHADOW_START);
 
 		set_pgd(pgdp, __pgd(__pa_symbol(tbl) | PGD_TYPE_TABLE));
@@ -299,7 +303,8 @@ static void __init clear_shadow(u64 start, u64 end)
 
 static void __init kasan_init_shadow(void)
 {
-	static pud_t pud[2][PTRS_PER_PUD] __initdata __aligned(PAGE_SIZE);
+	static pud_t pud[2][MAX_PTRS_PER_PUD] __initdata
+		__aligned(PAGE_SIZE_MAX);
 	u64 kimg_shadow_start, kimg_shadow_end;
 	u64 mod_shadow_start;
 	u64 vmalloc_shadow_end;
