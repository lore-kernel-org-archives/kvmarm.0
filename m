Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617582;
	b=iVmX8QCHqu7RU/1xUaSJ8WfthLgdu/Si6bfzl2pLkSAUM/DcUi2jpLDJZrzPEChBQWgQ
	 pqD9SjbUiLQkA9q58PuCjf4/mBIGKHJvwOtzk7SoAE140op+/eztB4HAyWf45+gd6EgCl
	 99rmRSOcYj+AtiS43CYjWYICYLwWdMn+stg9UvVjOSILw98KemlSSIjnmsNTreDJ4UBC/
	 w6KOR3Hr/1FtFYi/WVruTsFlrb49Lwuv4kSn0lAdwdpDa0eGOuZOAZdMdNNum/w306KDM
	 18kNGgpknzr8YFqg5tzD6J+DOmLzOkuizBJ8BlSakjKyKhzNxAgcPgE/KiVmLrIM95A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617582;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=AhieM/dHjlM0P4KWK8uCY0Fvx5cavvjWbrgyJ5rdpSc=;
	b=eOtWeTygUZL+9fQJVPa/5Y6reAVovg6HXc36oq6MlXnAx9eW+QoKPy22Ric3FmqQIdp+
	 O5bNtvEGGRkQErtRy/BjfIPmV800EERt9F2MplAF18dDSQPvxZXSii8FDZD6tcTUFovr1
	 9PF58nvP+JVsnYKWVUOADrRHd900WzMs8CM+/K6uCyQ8tqKfpVa2/9pgwyoFpD/n6qBHb
	 h1D5UEKXQd9a+bS3WjuRCqE5C7SR4g4FYgf4vKf3bVWsr8IRryf5evgYurgeEONDuHgda
	 N67EWQU5fdetwFZJZMznsBOR3Sd6izTgHdicvCvgh0UsbwU8h5g7+k0zT9XhXkglmcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F5OxRbc/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5AC2606A32D;
	Fri, 18 Dec 2026 18:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5OxRbc/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44A941F000D9;
	Fri, 18 Dec 2026 18:13:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617582;
	bh=AhieM/dHjlM0P4KWK8uCY0Fvx5cavvjWbrgyJ5rdpSc=;
	h=Date:From:To:Cc:Subject;
	b=F5OxRbc/DoR2oNoPrg8o1C8rXh/A2dWPYTNqvLmoo4ikuegOUkKaOhXdZW+yyQGqP
	 lQqBws58XjUvNAcd2c5RhwfxzKkrdYgwbefBvLmCrRBxghEW77MTxAjbWXzWKI0Pew
	 HwnRk/OKPTU8P0dg+duMjFFns24M9ErxwXXtf9ZvF63i7/AdIO6YTahQgxHuidQaBs
	 kG66vf7lGaOi2gpXu+aZ4Vg0zEKbrPm1M0DDNKS7SHQEyvDzckw3et81MDlwe1mbZ6
	 QRYdPruBwm1kramX/2eY0c927nN4XCBSY/xXdjJVDaZCSraHp34FK1IJNinuR/JN/I
	 ni6/Pt60xJLiA==
Date: Fri, 18 Dec 2026 10:13:01 -0800
From: Kees Cook <kees@kernel.org>
To: Marco Elver <elver@google.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Mostafa Saleh <smostafa@google.com>,
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev,
	linux-hardening@vger.kernel.org, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Mark Rutland <mark.rutland@arm.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com,
	linux-kbuild@vger.kernel.org
Subject: [PATCH] ubsan: Allow sanitizers to warn when UBSAN_TRAP is enabled
Message-ID: <20261217110524.2799846-1-kees@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

UBSAN_TRAP applies to every enabled sanitizer. A kernel that wants
out-of-bounds array accesses to trap therefore has to either trap on
every other sanitizer too, or give up their warnings by disabling them.
Bit-shift overflows, for example, are often harmless, but are still
worth knowing about.

Add UBSAN_BOUNDS_WARN, UBSAN_SHIFT_WARN, UBSAN_DIV_ZERO_WARN,
UBSAN_BOOL_WARN, and UBSAN_ENUM_WARN, which make these sanitizers warn
instead of trap. They default to off, so UBSAN_TRAP keeps trapping on
everything unless asked otherwise. hardening.config keeps array bounds
trapping, and LKDTM expects its array bounds tests to survive with
UBSAN_BOUNDS_WARN.

Build the reporting functions whenever at least one sanitizer warns.
KVM's hypervisor code at EL2 on arm64 can't call them, so have it trap
on every enabled sanitizer. UBSAN_BOUNDS_WARN disables
UBSAN_LOCAL_BOUNDS there as well.

Tested on x86 with Clang 23 and GCC 13: in QEMU, lib/test_ubsan.c and
LKDTM's ARRAY_BOUNDS, FAM_BOUNDS, and PTR_BOUNDS warn or trap as
configured. On arm64, only built with Clang 23: the EL2 object traps and
calls no reporting function.

Written with an LLM's help.

Signed-off-by: Kees Cook <kees@kernel.org>
---
The other sanitizers get no such option: nothing can go on after
UBSAN_UNREACHABLE, UBSAN_ALIGNMENT already excludes UBSAN_TRAP, and
UBSAN_INTEGER_WRAP is still marked BROKEN.

 arch/arm64/kvm/hyp/nvhe/Makefile |  1 +
 drivers/misc/lkdtm/bugs.c        | 24 ++++++++------
 include/linux/sched.h            |  2 +-
 kernel/configs/hardening.config  |  1 +
 lib/Kconfig.ubsan                | 56 +++++++++++++++++++++++++++++++-
 lib/ubsan.c                      |  4 +--
 scripts/Makefile.ubsan           |  7 ++++
 7 files changed, 81 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/Makefile b/arch/arm64/kvm/hyp/nvhe/Makefile
index 56a7e2c05f73a..b0258761602c6 100644
--- a/arch/arm64/kvm/hyp/nvhe/Makefile
+++ b/arch/arm64/kvm/hyp/nvhe/Makefile
@@ -110,4 +110,5 @@ ifeq ($(CONFIG_UBSAN_KVM_EL2),y)
 UBSAN_SANITIZE := y
 # Always use brk and not hooks
 ccflags-y += $(CFLAGS_UBSAN_TRAP)
+CFLAGS_UBSAN := $(filter-out -fno-sanitize-trap=%, $(CFLAGS_UBSAN))
 endif
diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
index 2761685cf4f87..4eec17168cd41 100644
--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -414,6 +414,17 @@ static void lkdtm_OVERFLOW_UNSIGNED(void)
 	ignored = value;
 }
 
+static void pr_expected_bounds_config(void)
+{
+	if (IS_ENABLED(CONFIG_UBSAN_BOUNDS_WARN))
+		pr_warn("This is expected, since this %s was built with CONFIG_UBSAN_BOUNDS_WARN=y\n",
+			lkdtm_kernel_info);
+	else if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
+		pr_expected_config(CONFIG_UBSAN_TRAP);
+	else
+		pr_expected_config(CONFIG_UBSAN_BOUNDS);
+}
+
 /* Intentionally using unannotated flex array definition. */
 struct array_bounds_flex_array {
 	int one;
@@ -460,10 +471,7 @@ static void lkdtm_ARRAY_BOUNDS(void)
 	kfree(not_checked);
 	kfree(checked);
 	pr_err("FAIL: survived array bounds overflow!\n");
-	if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
-		pr_expected_config(CONFIG_UBSAN_TRAP);
-	else
-		pr_expected_config(CONFIG_UBSAN_BOUNDS);
+	pr_expected_bounds_config();
 }
 
 struct lkdtm_cb_fam {
@@ -500,10 +508,8 @@ static void lkdtm_FAM_BOUNDS(void)
 	if (!IS_ENABLED(CONFIG_CC_HAS_COUNTED_BY))
 		pr_warn("This is expected since this %s was built with a compiler that does not support __counted_by\n",
 			lkdtm_kernel_info);
-	else if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
-		pr_expected_config(CONFIG_UBSAN_TRAP);
 	else
-		pr_expected_config(CONFIG_UBSAN_BOUNDS);
+		pr_expected_bounds_config();
 }
 
 struct lkdtm_extra {
@@ -573,10 +579,8 @@ static void lkdtm_PTR_BOUNDS(void)
 	if (!IS_ENABLED(CONFIG_CC_HAS_COUNTED_BY_PTR))
 		pr_warn("This is expected since this %s was built with a compiler that does not support __counted_by_ptr\n",
 			lkdtm_kernel_info);
-	else if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
-		pr_expected_config(CONFIG_UBSAN_TRAP);
 	else
-		pr_expected_config(CONFIG_UBSAN_BOUNDS);
+		pr_expected_bounds_config();
 }
 
 static void lkdtm_CORRUPT_LIST_ADD(void)
diff --git a/include/linux/sched.h b/include/linux/sched.h
index adde12445b41d..f51d24d2003c8 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1309,7 +1309,7 @@ struct task_struct {
 	struct held_lock		held_locks[MAX_LOCK_DEPTH];
 #endif
 
-#if defined(CONFIG_UBSAN) && !defined(CONFIG_UBSAN_TRAP)
+#ifdef CONFIG_UBSAN_WARN
 	unsigned int			in_ubsan;
 #endif
 
diff --git a/kernel/configs/hardening.config b/kernel/configs/hardening.config
index 26831a2a57392..35ff657f6221c 100644
--- a/kernel/configs/hardening.config
+++ b/kernel/configs/hardening.config
@@ -43,6 +43,7 @@ CONFIG_FORTIFY_SOURCE=y
 CONFIG_UBSAN=y
 CONFIG_UBSAN_TRAP=y
 CONFIG_UBSAN_BOUNDS=y
+# CONFIG_UBSAN_BOUNDS_WARN is not set
 # CONFIG_UBSAN_SHIFT is not set
 # CONFIG_UBSAN_DIV_ZERO is not set
 # CONFIG_UBSAN_UNREACHABLE is not set
diff --git a/lib/Kconfig.ubsan b/lib/Kconfig.ubsan
index 1ecaae7064d2a..c36bd64d11687 100644
--- a/lib/Kconfig.ubsan
+++ b/lib/Kconfig.ubsan
@@ -35,6 +35,14 @@ config UBSAN_TRAP
 	  out the details of a UBSAN violation. It makes the kernel log
 	  output less useful for bug reports.
 
+	  Sanitizers that should only warn can be chosen one by one with
+	  their UBSAN_*_WARN options.
+
+config UBSAN_WARN
+	def_bool !UBSAN_TRAP
+	help
+	  At least one sanitizer warns instead of trapping.
+
 config CC_HAS_UBSAN_BOUNDS_STRICT
 	def_bool $(cc-option,-fsanitize=bounds-strict)
 	help
@@ -65,6 +73,16 @@ config UBSAN_BOUNDS
 	  to the {str,mem}*cpy() family of functions (that is addressed
 	  by CONFIG_FORTIFY_SOURCE).
 
+config UBSAN_BOUNDS_WARN
+	bool "Warn about array index overflows instead of trapping"
+	depends on UBSAN_BOUNDS && UBSAN_TRAP
+	depends on $(cc-option,-fno-sanitize-trap=bounds)
+	select UBSAN_WARN
+	help
+	  Log array index overflows and let the code continue, even though
+	  CONFIG_UBSAN_TRAP is enabled. This leaves out
+	  CONFIG_UBSAN_LOCAL_BOUNDS, which can only trap.
+
 config UBSAN_BOUNDS_STRICT
 	def_bool UBSAN_BOUNDS && CC_HAS_UBSAN_BOUNDS_STRICT
 	help
@@ -78,7 +96,7 @@ config UBSAN_ARRAY_BOUNDS
 	  the correct options in Makefile.ubsan.
 
 config UBSAN_LOCAL_BOUNDS
-	def_bool UBSAN_ARRAY_BOUNDS && UBSAN_TRAP
+	def_bool UBSAN_ARRAY_BOUNDS && UBSAN_TRAP && !UBSAN_BOUNDS_WARN
 	help
 	  This option enables Clang's -fsanitize=local-bounds which traps
 	  when an access through a pointer that is derived from an object
@@ -94,6 +112,15 @@ config UBSAN_SHIFT
 	  operations that overflow to the left or go switch to negative
 	  for signed types.
 
+config UBSAN_SHIFT_WARN
+	bool "Warn about bit-shift overflows instead of trapping"
+	depends on UBSAN_SHIFT && UBSAN_TRAP
+	depends on $(cc-option,-fno-sanitize-trap=shift)
+	select UBSAN_WARN
+	help
+	  Log bit-shift overflows and let the code continue, even though
+	  CONFIG_UBSAN_TRAP is enabled.
+
 config UBSAN_DIV_ZERO
 	bool "Perform checking for integer divide-by-zero"
 	depends on $(cc-option,-fsanitize=integer-divide-by-zero)
@@ -106,6 +133,15 @@ config UBSAN_DIV_ZERO
 	  kernel's existing exception handling, though it can provide greater
 	  debugging information.
 
+config UBSAN_DIV_ZERO_WARN
+	bool "Warn about integer divide-by-zero instead of trapping"
+	depends on UBSAN_DIV_ZERO && UBSAN_TRAP
+	depends on $(cc-option,-fno-sanitize-trap=integer-divide-by-zero)
+	select UBSAN_WARN
+	help
+	  Log integer divide-by-zero and let the code continue, even though
+	  CONFIG_UBSAN_TRAP is enabled.
+
 config UBSAN_UNREACHABLE
 	bool "Perform checking for unreachable code"
 	# objtool already handles unreachable checking and gets angry about
@@ -142,6 +178,15 @@ config UBSAN_BOOL
 	  This option enables -fsanitize=bool which checks for boolean values being
 	  loaded that are neither 0 nor 1.
 
+config UBSAN_BOOL_WARN
+	bool "Warn about non-boolean values instead of trapping"
+	depends on UBSAN_BOOL && UBSAN_TRAP
+	depends on $(cc-option,-fno-sanitize-trap=bool)
+	select UBSAN_WARN
+	help
+	  Log non-boolean values and let the code continue, even though
+	  CONFIG_UBSAN_TRAP is enabled.
+
 config UBSAN_ENUM
 	bool "Perform checking for out of bounds enum values"
 	default UBSAN
@@ -150,6 +195,15 @@ config UBSAN_ENUM
 	  This option enables -fsanitize=enum which checks for values being loaded
 	  into an enum that are outside the range of given values for the given enum.
 
+config UBSAN_ENUM_WARN
+	bool "Warn about out of bounds enum values instead of trapping"
+	depends on UBSAN_ENUM && UBSAN_TRAP
+	depends on $(cc-option,-fno-sanitize-trap=enum)
+	select UBSAN_WARN
+	help
+	  Log out of bounds enum values and let the code continue, even though
+	  CONFIG_UBSAN_TRAP is enabled.
+
 config UBSAN_ALIGNMENT
 	bool "Perform checking for misaligned pointer usage"
 	default !HAVE_EFFICIENT_UNALIGNED_ACCESS
diff --git a/lib/ubsan.c b/lib/ubsan.c
index 456e3dd8f4ea8..9604809165384 100644
--- a/lib/ubsan.c
+++ b/lib/ubsan.c
@@ -99,7 +99,7 @@ const char *report_ubsan_failure(u32 check_type)
 
 #endif
 
-#ifndef CONFIG_UBSAN_TRAP
+#ifdef CONFIG_UBSAN_WARN
 static const char * const type_check_kinds[] = {
 	"load of",
 	"store to",
@@ -558,4 +558,4 @@ void __ubsan_handle_alignment_assumption(void *_data, unsigned long ptr,
 }
 EXPORT_SYMBOL(__ubsan_handle_alignment_assumption);
 
-#endif /* !CONFIG_UBSAN_TRAP */
+#endif /* CONFIG_UBSAN_WARN */
diff --git a/scripts/Makefile.ubsan b/scripts/Makefile.ubsan
index 734a102e6b561..3d95cbb69ad44 100644
--- a/scripts/Makefile.ubsan
+++ b/scripts/Makefile.ubsan
@@ -15,6 +15,13 @@ ubsan-cflags-$(CONFIG_UBSAN_BOOL)		+= -fsanitize=bool
 ubsan-cflags-$(CONFIG_UBSAN_ENUM)		+= -fsanitize=enum
 ubsan-cflags-$(CONFIG_UBSAN_TRAP)		+= $(CFLAGS_UBSAN_TRAP)
 
+# Sanitizers that warn under UBSAN_TRAP. These must follow CFLAGS_UBSAN_TRAP.
+ubsan-cflags-$(CONFIG_UBSAN_BOUNDS_WARN)	+= -fno-sanitize-trap=bounds
+ubsan-cflags-$(CONFIG_UBSAN_SHIFT_WARN)		+= -fno-sanitize-trap=shift
+ubsan-cflags-$(CONFIG_UBSAN_DIV_ZERO_WARN)	+= -fno-sanitize-trap=integer-divide-by-zero
+ubsan-cflags-$(CONFIG_UBSAN_BOOL_WARN)		+= -fno-sanitize-trap=bool
+ubsan-cflags-$(CONFIG_UBSAN_ENUM_WARN)		+= -fno-sanitize-trap=enum
+
 export CFLAGS_UBSAN := $(ubsan-cflags-y)
 
 ubsan-integer-wrap-cflags-$(CONFIG_UBSAN_INTEGER_WRAP)     +=	\

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
