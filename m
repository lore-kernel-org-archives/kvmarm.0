Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915570;
	b=MuzLvzNd0O33dD9RACno7/Gm9KfdlhEW6Zii/5rInbkghvNw6kTeicoAsaTDpj/Tk4Vs
	 IxUNrdj12cvM9k4FhCD69F2isrWGKlWUHiJPKsxLkjR1Kr/ALE7UMzHuQyhZ0x9drjdWY
	 /O4HfAbz2VJh8u/5LzyTS6uHopvxSdaFGi7T1oYek3A9aRFArtdCIlyl3HL9X5REUOUnB
	 XEZvC4vO8vgZOm0igu7ZlP4cI+o2/Wr9ud/AV1aTF+Zj5jJnfQhYL2jhgCE0hs9fRTTwO
	 EALdt07pY7x+0zaMt+soRTqiIFd0N1ZcQNoqNyF8zoptPCrljezolVSofsUmAGK74tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915570;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CgvNETFXCt0DXJf1+MjV+no8tMoPmtUjrujVRwmbLB0=;
	b=J6+U+q3eaO7jZQetwoWyynpWS8GCIGoyypBuRyX8hqWd18QIuJILJIl4e4lgWczweMDz
	 zCqAPKnOUax2lPz8FBJu+GP9acFHLPGsam8ZhvRrAQSVLG1e+3CkCWlr/C8uxvbeB8MeU
	 aPtV9BIaccXL07SEy0OrfRrKh6z13WyY12ZtUbImRTmuFf4jMbhxGJQbUu5IRRSTxTsd8
	 aXNMV5YGQyVYW/ocqcpN6Auh2LmYUna6/PUc+z/vwdWXzSwsQaUpm37oeCqXMRCjktxht
	 WfqcQ6HCuPuqZzRk4ksXfj3pQut7EYW2X9A0hFBqJbqNxROXD94xjEAS33l2LzDHBlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfGiYo5o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F26F606A32F;
	Thu, 10 Dec 2026 15:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfGiYo5o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8506B1F0092B;
	Thu, 10 Dec 2026 15:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915569;
	bh=CgvNETFXCt0DXJf1+MjV+no8tMoPmtUjrujVRwmbLB0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DfGiYo5oRa4D5xqCytHGWa3WehsCxBYCBv9/OIHwle7AXZFHQvNj2jhC5E57P/QI6
	 OS9h3Sagk2BAJc1FIpFZ4soJTYgAZLdAJg0xSZiAm/jL+vk+x9eY/PI2yRYBMI72lS
	 wTMP4u7J2OozMpNTur8JkcAWscHs4PQw7ihat79KcTQN1HhVcKoEX2gyri0BgjYdiZ
	 5YPxMck8FI5Tiv3JdNFPjbZv5QzXjvTfdkUHdfbyV64y0a9JjuAt+TcJQxxqtRNZqn
	 ZF0MjJMy506GYttC3yDOQM7yEcJWLuovYzpX6xcJ+/oNa+z6WyGh30Gt5U8zGcR1ak
	 EhUcphJP6sGwQ==
Message-ID: <sashiko-outbox-261412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] arm64: dynamically enable st64bv0 for SVA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnd Bergmann" <arnd@kernel.org>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261210145406.2786343-3-arnd@kernel.org>
References: <20261210145406.2786343-1-arnd@kernel.org>
 <20261210145406.2786343-3-arnd@kernel.org>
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
Date: Thu, 10 Dec 2026 15:12:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] arm64: deactivate_ls64_accdata() omits update_sctlr_el1(),
  leaking EnAS0/PASID
- [Low] arm64: booting.rst omits nACCDATA_EL1 FGT bits for
  FEAT_LS64_ACCDATA
- [Low] arm64: kvm: verify whether FEAT_LS64_ACCDATA requires FEAT_FGT
  for ACCDATA_EL1
--

commit 87c6449e8ba3c3a212fb6696625093d3ad7723a1
Author: Arnd Bergmann <arnd@arndb.de>

arm64: dynamically enable st64bv0 for SVA

This commit adds support for FEAT_LS64_ACCDATA on arm64 by trapping the fir=
st
userspace st64bv0 instruction to load the mm's SVA PASID into ACCDATA_EL1 a=
nd
enable SCTLR_EL1.EnAS0, switching ACCDATA_EL1 across context switches and
suspend, and clearing EnAS0 on fork, exec, and exit.

> diff --git a/Documentation/arch/arm64/booting.rst b/Documentation/arch/ar=
m64/booting.rst
> index dae5ff9fae265..ce21ff4ebf623 100644
> --- a/Documentation/arch/arm64/booting.rst
> +++ b/Documentation/arch/arm64/booting.rst
> @@ -569,6 +569,12 @@ Before jumping into the kernel, the following condit=
ions must be met:
> =20
>      - HCRX_EL2.EnASR (bit 2) must be initialised to 0b1.
> =20
> +  For CPUs with support for 64-byte EL0 stores with status (FEAT_LS64_AC=
CDATA):
> +
> +  - If the kernel is entered at EL1 and EL2 is present:
> +
> +    - HCRX_EL2.EnAS0 (bit 0) must be initialised to 0b1.
> +
>  The requirements described above for CPU mode, caches, MMUs, architected
>  timers, coherency and system registers apply to all CPUs.  All CPUs must
>  enter the kernel in the same exception level.  Where the values document=
ed

[Severity: Low]
Should this section also document HFGRTR_EL2.nACCDATA_EL1 (bit 50) and
HFGWTR_EL2.nACCDATA_EL1 (bit 50)?

__init_el2_fgt in arch/arm64/include/asm/el2_setup.h sets bit 50 in both
HFGRTR_EL2 and HFGWTR_EL2 to disable EL2 traps on ACCDATA_EL1.  An EL2
bootloader or hypervisor following booting.rst on a CPU with FEAT_FGT would
leave bit 50 clear, causing EL1 accesses to SYS_ACCDATA_EL1 to trap
unexpectedly to EL2.

> diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
> index f28c54007cf9f..c4f555e04348a 100644
> --- a/arch/arm64/Kconfig
> +++ b/arch/arm64/Kconfig
> @@ -2309,6 +2309,19 @@ config ARM64_EPAN
> =20
>  	  The feature is detected at runtime, and will remain disabled
>  	  if the cpu does not implement the feature.
> +
> +config ARM64_LS64_ACCDATA
> +	bool "Enable support for 64-byte EL0 stores with status (LS64_ACCDATA)"
> +	depends on IOMMU_SVA
> +	default y
> +	help
> +	  64-byte EL0 stores with status use the st64bv0 instruction to
> +	  initiate a transaction on an I/O device with shared virtual
> +	  addressing.
> +
> +	  The feature is detected at runtime, and will remain disabled
> +	  if the cpu does not implement the feature.
> +
>  endmenu # "ARMv8.7 architectural features"

[Severity: Low]
This question rests on an ARM architecture detail that could not be confirm=
ed
from the kernel source: can a CPU implement FEAT_LS64_ACCDATA without
FEAT_FGT?

With CONFIG_ARM64_LS64_ACCDATA enabled, ctxt_has_accdata() (updated in comm=
it
"arm64: kvm: save and restore ACCDATA_EL1 if used by host") returns false
when a KVM guest does not advertise FEAT_LS64_ACCDATA, skipping saving and
restoring host ACCDATA_EL1 and relying on fine-grained traps instead.
Because __activate_traps_hfgxtr() and kvm_vcpu_load_fgt() return early when
ARM64_HAS_FGT is absent, if such hardware is permitted then a guest with
LS64_ACCDATA hidden could read or overwrite the host thread's ACCDATA_EL1
PASID.

[ ... ]

> diff --git a/arch/arm64/include/asm/mmu_context.h b/arch/arm64/include/as=
m/mmu_context.h
> index 803b687581527..6607372666763 100644
> --- a/arch/arm64/include/asm/mmu_context.h
> +++ b/arch/arm64/include/asm/mmu_context.h
> @@ -313,11 +313,22 @@ static inline bool arch_vma_access_permitted(struct=
 vm_area_struct *vma,
>  	return por_el0_allows_pkey(vma_pkey(vma), write, execute);
>  }
> =20
> +static inline void deactivate_ls64_accdata(struct task_struct *tsk)
> +{
> +	if (!IS_ENABLED(CONFIG_ARM64_LS64_ACCDATA))
> +		return;
> +
> +	preempt_disable();
> +	tsk->thread.sctlr_user &=3D ~SCTLR_EL1_EnAS0;
> +	preempt_enable();
> +}
> +
>  #define deactivate_mm deactivate_mm
>  static inline void deactivate_mm(struct task_struct *tsk,
>  			struct mm_struct *mm)
>  {
>  	gcs_free(tsk);
> +	deactivate_ls64_accdata(tsk);
>  }

[Severity: Critical]
Does deactivate_ls64_accdata() need to call update_sctlr_el1() to keep
hardware SCTLR_EL1 in sync with tsk->thread.sctlr_user?

__switch_to() skips update_sctlr_el1() whenever prev->thread.sctlr_user =3D=
=3D
next->thread.sctlr_user.  When a task with SCTLR_EL1_EnAS0 set exits via
exit_mm() -> mm_exit_exec_release() -> deactivate_mm() ->
deactivate_ls64_accdata(), clearing SCTLR_EL1_EnAS0 only in software leaves
hardware SCTLR_EL1.EnAS0 enabled and ACCDATA_EL1 holding the exiting task's
PASID.  When that task schedules out to an unrelated task with matching
sctlr_user, __switch_to() skips update_sctlr_el1() and
ls64_accdata_thread_switch() returns early, leaking hardware EnAS0=3D1 and =
the
stale or reallocated PASID in ACCDATA_EL1 to the next task.

On execve(), begin_new_exec() also calls exec_mmap() (which runs
deactivate_ls64_accdata()) before flush_thread(), so flush_ls64_accdata()
sees SCTLR_EL1_EnAS0 already clear and returns early without calling
update_sctlr_el1(), leaving hardware EnAS0 enabled across exec.

Also, deactivate_ls64_accdata() runs preempt_disable(), writes
tsk->thread.sctlr_user, and preempt_enable() unconditionally on every exit
and exec even on CPUs without FEAT_LS64_ACCDATA or tasks that never enabled
EnAS0.  Guarding on !system_supports_ls64_accdata() ||
!(tsk->thread.sctlr_user & SCTLR_EL1_EnAS0) and calling
update_sctlr_el1(tsk->thread.sctlr_user) when tsk =3D=3D current inside the
preempt-disabled section fixes both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210145406.2786=
343-2-arnd@kernel.org?part=3D2
