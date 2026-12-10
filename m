Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915998;
	b=aS2IJn45CD4t+/DHc9123CVYptyplWk2ybQlYDxmbqWu7qVQ59vIiyts30xVI9MeNSEV
	 w9l5rc6fVyXAoutIKx5R09yCT4Zl09C57X8jdhmMcIvYPbOW4kDs8XTlhkAUfdYwqqKWP
	 y1HEIwtHNjKzm0mlrKT/OhMkOwM//xOcmziCd0EU14V7LW8ljTZUDDkJHNdWUlJmGWWQY
	 YhTpgXumJOvw+od9u9V9DvFfITVGTFlMwRj/UEjiKYxKHWU+BYrvsJ8C53fJIdMG6aoUk
	 mGlHnOgOt+hBZQRXR8Njk84TbhL6suog7aMcpEJy9lDtjOtGICjkdZg5v3wKG2ifZgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915998;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2cLIOAQyDFcypv0GUdDsxqaNme28b+sgKn2XhaIsB8w=;
	b=gbycOEq8zqt4Y7bnFlzwUxUsLF8rKoJ/wr/cmBXr3WdyKnBjAKVTYanfsIVIWEwZXa0Z
	 Ty/6BDRoGTPGgtuDyV3/yElfq5JXKPl/S8Yl9xFXpPOVsA77FDtE+YxkGDS0km/g61v00
	 oV0CnKOcvjXHyDWMMoTDDq15olxRNhbMtBE4AP6BQ/0wcQkYCig28SGABjAXiGpe8JH6+
	 iSPlbJY91zUxuza22aic8uBSO0r5LD01i7wMRBPZ9uKMQJUU459+v4RQsgqQ4N7N7+7XX
	 ageiXM0G/bvQNtMBAIq71DKY+HMN7JAWmThI6t9v6y3g1VooMo6dNFKLHXWAaEnfC5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVC7855Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCF0606A336;
	Thu, 10 Dec 2026 15:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVC7855Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5667F1F00A17;
	Thu, 10 Dec 2026 15:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915998;
	bh=2cLIOAQyDFcypv0GUdDsxqaNme28b+sgKn2XhaIsB8w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oVC7855YIFwtYu76cCgf2hVbhIHdNNehcRLpPDXiTsmJJoUFScxWU+3f5lCRbvP4t
	 A+4zW7WLl01MWkxZMQ2ce166lIUUYV4BwBypZvAL4Z7CxHFTL4ouz/52YtlPzOYzpL
	 Gpgyr3o/5VhJDz5fVDw4r/nHx7UPFydo1/0P0peUC7K0q+YsgUESAF+dynDrmqEGFz
	 glgjibUdsVL6nQWIkNFI8SsjSTKCR2u4KKqkQl9w8iMQNP9fUr4QMsNaagQ0m4jJJ3
	 YsqkQLPoQRhTe/YQGAdeacul1gETveUpZqmgoijOZMg1JX0xPpZKnpBn/kEgB/WSz4
	 geS8Fx9/S1ZgA==
Message-ID: <sashiko-outbox-261427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] arm64: add HWCAP3_LS64_ACCDATA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnd Bergmann" <arnd@kernel.org>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261210145406.2786343-4-arnd@kernel.org>
References: <20261210145406.2786343-1-arnd@kernel.org>
 <20261210145406.2786343-4-arnd@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:19:57 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] arm64: deactivate_ls64_accdata() omits update_sctlr_el1()
  leaking PASID
- [Medium] arm64: HWCAP3_LS64_ACCDATA exposed when
  CONFIG_ARM64_LS64_ACCDATA=3Dn
- [Low] arm64: KVM ctxt_has_accdata() relies on FEAT_FGT without
  checking it
- [Low] arm64: booting.rst omits HFGRTR_EL2/HFGWTR_EL2.nACCDATA_EL1 for
  EL1 boot
- [Low] arm64: HWCAP3_LS64_ACCDATA doc implies disabled EL0 FEAT_LS64_V
  (st64bv)
--

commit 80eb270641a8a6115e1bc1b04ad486ec5f7ef258
Author: Arnd Bergmann <arnd@arndb.de>

arm64: add HWCAP3_LS64_ACCDATA

This commit exposes HWCAP3_LS64_ACCDATA in AT_HWCAP3 and "ls64accdata" in
/proc/cpuinfo when ID_AA64ISAR1_EL1.LS64 indicates FEAT_LS64_ACCDATA, and
documents the new hwcap in elf_hwcaps.rst.

Link: https://www.kernel.org/doc/html/v7.3/arch/x86/sva.html#enqcmd [1]

> diff --git a/Documentation/arch/arm64/elf_hwcaps.rst b/Documentation/arch=
/arm64/elf_hwcaps.rst
> index f60ca5612daa4..9bd5be730eaad 100644
> --- a/Documentation/arch/arm64/elf_hwcaps.rst
> +++ b/Documentation/arch/arm64/elf_hwcaps.rst
> @@ -478,6 +478,15 @@ HWCAP3_SVE_LUT6
>      Functionality implied by ID_AA64PFR0_EL1.SVE =3D=3D 0b0001 and
>      ID_AA64ISAR2_EL1.LUT =3D=3D 0b0010.
> =20
> +HWCAP3_LS64_ACCDATA
> +    Functionality implied by ID_AA64ISAR1_EL1.LS64 =3D=3D 0b0011.
> +    Note that the function of instruction st64bv0 requires support
> +    by CPU, system and target (device) memory location and a matching
> +    device driver.  HWCAP3_LS64_ACCDATA implies only the support in
> +    CPU and the kernel.
> +    If HWCAP3_LS64_ACCDATA is available but the current task
> +    has never mmapped an corresponding device, st64bv0 signals
> +    SIGBUS instead of writing the status to the result register.

[Severity: Low]
Does the "Functionality implied by ID_AA64ISAR1_EL1.LS64 =3D=3D 0b0011." wo=
rding
imply that FEAT_LS64_V (st64bv) is available to userspace?

Section 2 of elf_hwcaps.rst defines that phrase as indicating all
functionality implied by that ID-register value, and ID_AA64ISAR1_EL1.LS64 =
is
a cumulative enum where 0b0011 (LS64_ACCDATA) supersedes 0b0010 (LS64_V).
However, cpu_enable_ls64_v() clears SCTLR_EL1_EnASR to disable EL0 st64bv a=
nd
do_el0_other() delivers SIGILL for ESR_ELx_ISS_OTHER_ST64BV.  Noting that
st64bv remains disabled at EL0 would prevent userspace from assuming it is
usable.

[ ... ]

> diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeatur=
e.c
> index 866385b490eb7..8f874e344e52d 100644
> --- a/arch/arm64/kernel/cpufeature.c
> +++ b/arch/arm64/kernel/cpufeature.c
> @@ -3223,6 +3223,7 @@ static const struct arm64_cpu_capabilities arm64_el=
f_hwcaps[] =3D {
>  	HWCAP_CAP(ID_AA64ISAR1_EL1, DGH, IMP, CAP_HWCAP, KERNEL_HWCAP_DGH),
>  	HWCAP_CAP(ID_AA64ISAR1_EL1, I8MM, IMP, CAP_HWCAP, KERNEL_HWCAP_I8MM),
>  	HWCAP_CAP(ID_AA64ISAR1_EL1, LS64, LS64, CAP_HWCAP, KERNEL_HWCAP_LS64),
> +	HWCAP_CAP(ID_AA64ISAR1_EL1, LS64, LS64_ACCDATA, CAP_HWCAP, KERNEL_HWCAP=
_LS64_ACCDATA),
>  	HWCAP_CAP(ID_AA64ISAR2_EL1, LUT, IMP, CAP_HWCAP, KERNEL_HWCAP_LUT),
>  	HWCAP_CAP(ID_AA64ISAR3_EL1, FAMINMAX, IMP, CAP_HWCAP, KERNEL_HWCAP_FAMI=
NMAX),
>  	HWCAP_CAP(ID_AA64ISAR3_EL1, LSFE, IMP, CAP_HWCAP, KERNEL_HWCAP_LSFE),

[Severity: Medium]
Should this arm64_elf_hwcaps[] entry be guarded by
#ifdef CONFIG_ARM64_LS64_ACCDATA, like the other Kconfig-gated features in
this table?

When CONFIG_ARM64_LS64_ACCDATA=3Dn, system_supports_ls64_accdata() returns
false, so an EL0 st64bv0 traps into do_el0_other() and injects SIGILL inste=
ad
of enabling ACCDATA_EL1 or signalling SIGBUS.  This contradicts the
elf_hwcaps.rst description added here, and under CONFIG_IOMMU_SVA=3Dy with
CONFIG_ARM64_LS64_ACCDATA=3Dn a process that binds SVA via
iommu_sva_bind_device() and sees HWCAP3_LS64_ACCDATA will crash with SIGILL.

Guarding this entry with #ifdef CONFIG_ARM64_LS64_ACCDATA and updating the
commit message would keep AT_HWCAP3 consistent with kernel support.

[Severity: Critical]
In the earlier commit "arm64: dynamically enable st64bv0 for SVA" in this
series, does deactivate_ls64_accdata() leak hardware SCTLR_EL1.EnAS0 and the
old PASID in ACCDATA_EL1 across exit() and execve()?

arch/arm64/include/asm/mmu_context.h:deactivate_ls64_accdata() {
	if (!IS_ENABLED(CONFIG_ARM64_LS64_ACCDATA))
		return;

	preempt_disable();
	tsk->thread.sctlr_user &=3D ~SCTLR_EL1_EnAS0;
	preempt_enable();
}

Because deactivate_ls64_accdata() clears SCTLR_EL1_EnAS0 only in
tsk->thread.sctlr_user without calling update_sctlr_el1(), software state a=
nd
hardware SCTLR_EL1 become desynchronized.

On exit(), exit_mm() -> mm_exit_exec_release() -> mm_release() ->
deactivate_mm() -> deactivate_ls64_accdata(current) clears the bit only in
software.  When __switch_to() switches to an unrelated task whose sctlr_user
matches prev->thread.sctlr_user, it skips update_sctlr_el1() and
ls64_accdata_thread_switch() returns early, leaving hardware
SCTLR_EL1.EnAS0=3D1 and the exiting process's PASID in ACCDATA_EL1 for anot=
her
unprivileged process to use with st64bv0 without trapping.

On execve(), exec_mmap() calls deactivate_ls64_accdata() before
flush_thread() calls flush_ls64_accdata(), so flush_ls64_accdata() sees
SCTLR_EL1_EnAS0 already clear in software and returns early, leaving the
pre-exec PASID active in the new image.  Calling
update_sctlr_el1(tsk->thread.sctlr_user) inside deactivate_ls64_accdata()
would keep hardware SCTLR_EL1 synchronized.

[Severity: Low]
In the earlier commit "arm64: kvm: save and restore ACCDATA_EL1 if used by
host" in this series, does ctxt_has_accdata() rely on an ARM64 architectural
guarantee that FEAT_LS64_ACCDATA implies FEAT_FGT and FEAT_HCX?

This rests on an architecture detail that could not be confirmed from the
kernel source: does the ARM64 architecture permit a CPU to implement
FEAT_LS64_ACCDATA (ID_AA64ISAR1_EL1.LS64 >=3D 0b0011) without FEAT_FGT or
FEAT_HCX?

Neither ARM64_HAS_LS64_ACCDATA nor ctxt_has_accdata() checks ARM64_HAS_FGT =
or
ARM64_HAS_HCX, while __activate_traps_hfgxtr() returns early when
ARM64_HAS_FGT is absent.  If the answer is yes, a guest with LS64_ACCDATA
hidden in its virtual ID_AA64ISAR1_EL1 would have neither fine-grained traps
enabled nor host ACCDATA_EL1 saved/restored or zeroed, allowing the guest to
read or overwrite the host's live ACCDATA_EL1.

[Severity: Low]
In the earlier commit "arm64: dynamically enable st64bv0 for SVA" in this
series, does the FEAT_LS64_ACCDATA section in
Documentation/arch/arm64/booting.rst omit HFGRTR_EL2.nACCDATA_EL1 (bit 50)
and HFGWTR_EL2.nACCDATA_EL1 (bit 50)?

When booting at EL2, __init_el2_fgt in arch/arm64/include/asm/el2_setup.h
sets bit 50 in both HFGRTR_EL2 and HFGWTR_EL2 to disable EL2 traps on EL1
accesses to ACCDATA_EL1, whereas booting.rst only lists HCRX_EL2.EnAS0
(bit 0).  A bootloader or hypervisor entering Linux at EL1 with EL2 and
FEAT_FGT present by following booting.rst could leave those bits clear and
cause unexpected EL2 traps when the kernel writes ACCDATA_EL1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210145406.2786=
343-2-arnd@kernel.org?part=3D3
