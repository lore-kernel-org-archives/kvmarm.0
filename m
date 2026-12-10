Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914483;
	b=OiRDB6kCnhoJzvCL/kisgIj+qm4BYm8cJ2WpNQDuFaxqEnBhscu9vbeSkxJPmYVRANn9
	 ZepFHTIbB70QlDAmMnKWRO6KOQowQ4WSUG3rNnHNvFIObODheODELsphCf43SXJVsqg0Q
	 nQVxtEzfPgLWY0/vqYCSLadwgA7ddFk3FbQc1kcwq+aowPlS5DF7MF2pNl4ADpoZUoY5G
	 JLFaFsz5uvRQxR8TuFIfs0QuA2Be6Gz5xrMjhvyr6SkGq6SOnaO98lvDdANJ90jUGdeHN
	 4a9ROWdHFxWe+w4bIlKoOPtpcXNDlWMNrXhsnUcdsZ8JhTpfZ8n5pd8Ggl/mv6Ff4bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cWMjK4bZzBtqpCvu6nAZDIg5YNtz7jH9/31m4AncB+k=;
	b=kYsqoFFzqlKLmAVeTZdrv4oN7oSbKWZ+aT+IbxNksU8xCRpZlyD+I3BaiZtebuKwRKW9
	 +APO696Za1RYEkz7e0lk8ryDZoX/og8aIG70aKfZZ+zdEImmT0n+FeQx8FCLlmCq9+7ZP
	 2imixO7ezTsa7ApUVQximErbJNMbmAu/nwEQNBjCpn7ePve2hR+SeJcRTq51w1xAQyZMR
	 3pa2fyhM2WQtyBMGkXNFIkmpBRRjncxAKC5Tz+Bb8Q8GYeiP6KYuCqGiIb99NSCWsfjS5
	 8FVTw0jvsLZaZl5+ggvpq2QmPNFNFGCv31IxB8oFQ5JNIZloyRrSm+qtr3SAiwwnwGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyCbsenU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C843606A327;
	Thu, 10 Dec 2026 14:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyCbsenU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31E6E1F00A04;
	Thu, 10 Dec 2026 14:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914483;
	bh=cWMjK4bZzBtqpCvu6nAZDIg5YNtz7jH9/31m4AncB+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LyCbsenURGtKwGFzdKfgPG4leb0I34ZRlBXik4mEb5+GK69fc+nPa2+htHu4fpcFq
	 vvRX/EynhjsXDSDbhTmBJu0Zvla5eyJS5FpGgp7s5hFq7yfLniSVQ5YnaCFDo1W2F3
	 UjELpl0NsBfbZvu2azk9Qd9DQV1aOksJlMJiKaLHJhnTcw8tME46Fa/Sei6OdTNC0u
	 sHhuLCs4TrfjjztakRG9WA2m8TKRba7n/m33gGSHUW4Vuwn2wDA8/G2rF2zYO4HHEp
	 aN09dBppiR/RLqfSrEWuksmtl3qar9a7b/+YZJ8O2bZJUqmviHANcL9yBKvlJTOKZA
	 DZKbcS2DsbrPQ==
From: Arnd Bergmann <arnd@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	apais@microsoft.com,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	hargar@linux.microsoft.com,
	Joey Gouly <joey.gouly@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Navneet Singh <navneetsingh@microsoft.com>,
	Oliver Upton <oupton@kernel.org>,
	rlmenge@gmail.com,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/4] arm64: add HWCAP3_LS64_ACCDATA
Date: Thu, 10 Dec 2026 15:54:05 +0100
Message-ID: <20261210145406.2786343-4-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210145406.2786343-1-arnd@kernel.org>
References: <20261210145406.2786343-1-arnd@kernel.org>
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

From: Arnd Bergmann <arnd@arndb.de>

LS64_ACCDATA extends the LS64 feature with the user-space st64bv0 instruction
and the EL1 ACCDATA register. Like LS64, it was added with Armv8.7, and it
roughly corresponds to the 'enqcmd' feature for shared hardware workqueues
on x86 CPUs as described in the kernel's SVA documentation. [1]

Userspace can check availability of HWCAP3_LS64_ACCDATA to see if the shared
hardware workqueue feature is possible. This will be reported regardless
of whether CONFIG_ARM64_LS64_ACCDATA is enabled, and a device driver may
still fail to enable SVA on a device depending on both kernel configuration
and hardware capabilities of the system.

Link: https://www.kernel.org/doc/html/v7.3/arch/x86/sva.html#enqcmd [1]
Signed-off-by: Arnd Bergmann <arnd@arndb.de>
---
 Documentation/arch/arm64/elf_hwcaps.rst | 9 +++++++++
 arch/arm64/include/uapi/asm/hwcap.h     | 1 +
 arch/arm64/kernel/cpufeature.c          | 1 +
 arch/arm64/kernel/cpuinfo.c             | 1 +
 4 files changed, 12 insertions(+)

diff --git a/Documentation/arch/arm64/elf_hwcaps.rst b/Documentation/arch/arm64/elf_hwcaps.rst
index f60ca5612daa..9bd5be730eaa 100644
--- a/Documentation/arch/arm64/elf_hwcaps.rst
+++ b/Documentation/arch/arm64/elf_hwcaps.rst
@@ -478,6 +478,15 @@ HWCAP3_SVE_LUT6
     Functionality implied by ID_AA64PFR0_EL1.SVE == 0b0001 and
     ID_AA64ISAR2_EL1.LUT == 0b0010.
 
+HWCAP3_LS64_ACCDATA
+    Functionality implied by ID_AA64ISAR1_EL1.LS64 == 0b0011.
+    Note that the function of instruction st64bv0 requires support
+    by CPU, system and target (device) memory location and a matching
+    device driver.  HWCAP3_LS64_ACCDATA implies only the support in
+    CPU and the kernel.
+    If HWCAP3_LS64_ACCDATA is available but the current task
+    has never mmapped an corresponding device, st64bv0 signals
+    SIGBUS instead of writing the status to the result register.
 
 4. Unused AT_HWCAP bits
 -----------------------
diff --git a/arch/arm64/include/uapi/asm/hwcap.h b/arch/arm64/include/uapi/asm/hwcap.h
index 10272ddb4d6f..c85c445275f6 100644
--- a/arch/arm64/include/uapi/asm/hwcap.h
+++ b/arch/arm64/include/uapi/asm/hwcap.h
@@ -155,5 +155,6 @@
 #define HWCAP3_F16F32DOT	(1UL << 9)
 #define HWCAP3_F16F32MM		(1UL << 10)
 #define HWCAP3_SVE_LUT6		(1UL << 11)
+#define HWCAP3_LS64_ACCDATA	(1UL << 12)
 
 #endif /* _UAPI__ASM_HWCAP_H */
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index c88ea4b93138..dcbe024284e0 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -3223,6 +3223,7 @@ static const struct arm64_cpu_capabilities arm64_elf_hwcaps[] = {
 	HWCAP_CAP(ID_AA64ISAR1_EL1, DGH, IMP, CAP_HWCAP, KERNEL_HWCAP_DGH),
 	HWCAP_CAP(ID_AA64ISAR1_EL1, I8MM, IMP, CAP_HWCAP, KERNEL_HWCAP_I8MM),
 	HWCAP_CAP(ID_AA64ISAR1_EL1, LS64, LS64, CAP_HWCAP, KERNEL_HWCAP_LS64),
+	HWCAP_CAP(ID_AA64ISAR1_EL1, LS64, LS64_ACCDATA, CAP_HWCAP, KERNEL_HWCAP_LS64_ACCDATA),
 	HWCAP_CAP(ID_AA64ISAR2_EL1, LUT, IMP, CAP_HWCAP, KERNEL_HWCAP_LUT),
 	HWCAP_CAP(ID_AA64ISAR3_EL1, FAMINMAX, IMP, CAP_HWCAP, KERNEL_HWCAP_FAMINMAX),
 	HWCAP_CAP(ID_AA64ISAR3_EL1, LSFE, IMP, CAP_HWCAP, KERNEL_HWCAP_LSFE),
diff --git a/arch/arm64/kernel/cpuinfo.c b/arch/arm64/kernel/cpuinfo.c
index 7c374b8c25af..5162babe0304 100644
--- a/arch/arm64/kernel/cpuinfo.c
+++ b/arch/arm64/kernel/cpuinfo.c
@@ -158,6 +158,7 @@ static const char *const hwcap_str[] = {
 	[KERNEL_HWCAP_F16F32DOT]	= "f16f32dot",
 	[KERNEL_HWCAP_F16F32MM]		= "f16f32mm",
 	[KERNEL_HWCAP_SVE_LUT6]		= "svelut6",
+	[KERNEL_HWCAP_LS64_ACCDATA]	= "ls64accdata",
 };
 
 #ifdef CONFIG_COMPAT
-- 
2.53.0

