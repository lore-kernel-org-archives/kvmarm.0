Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998165;
	b=lbwSvrlpEcXiS0PvvPiHgkiP5nsUjDQ1C6b00zvCnudKvPyFydKGEHTlhhfYqKi1xmSU
	 PGcY/0DGez09AyM3yD058Yr2wMGB+JBjWKDWZIjpIIBYG74D56wTi0aldlpa+HDJoWjt8
	 QTTdnkLvCDiaaNg3HcFglFJxMXqfELWxngEU5Yq/TVm859rWkbpouEOd2vjbhwWk2gND1
	 w3u0/U2rXplIFxM1mn6D+ZS0cRxLkEVf7lhOIRhqjWUymt6Nt5FIhQ0h8gtq3uBhxwbDu
	 XS+BUr/YzFn2pgbrvh9K1LZfFb2X/DgvIMqgg8kmQesfFkyv4lSZ7qYxJ6qSZP4schg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gq9QAdMta5Bez/tr7grXHFa7LVYWyd/gkmG3FN3ZGbQ=;
	b=ifankC3s/wJETm4s6luWvRQLZcfHmIPvEw/5WGRUCbhgPabtxi0aUgQs1mDKo7o2r8Re
	 QsYBi4BORH/gUmK08ygFpMieuaJvEXHzTAR2qHmfqxlDT4u1ZS3BJBZDTpuNlNlZifnku
	 Ys5WTDBtIVZSp9uqUDSTqxYigRDcOJVx+2gaCIXP6jcYKB/yDTx2NlmVKyLUlbDT1tn6I
	 dKDP6hO4AzFdDzS/cyejfLRKcpMDczLQetO7qMChxC2WB/o9aAWZq//QA2C4RL4RS4ZD2
	 wIX+ivfCCDBZhb/kmS0KZ7d/GSRQ0dkDdkalkqYaG6/3f+lfb/sTCtT0PhaExCE+zVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NO8Dl88L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7534C606A31A;
	Wed, 23 Dec 2026 03:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NO8Dl88L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B9051F000DA;
	Wed, 23 Dec 2026 03:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998165;
	bh=Gq9QAdMta5Bez/tr7grXHFa7LVYWyd/gkmG3FN3ZGbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NO8Dl88LSNSxm2xCcoHKaOFE8Z7KG0z4cUmEVKMWX3Z0WLPHOj0PEu5uzq9U8bcVQ
	 zKbBlHnQ+acagUr6U3kmdgaEijCMUodF3xxsL7WfnpEvGXjdFAWmaArjQIp6I0jcUw
	 TkI7btKXj2lAGA5Lv/7GaeO+vEt/bUj1acRseYK3ODcfzkok0PhWz68mUoHiUYWDGg
	 B75aqu3djU+pIx+YeN60AwBP3im3d4MDS+WopxQxLxP2vanPEURCAVbYYTHXUpS/k2
	 dc566RA48iZnDSCesljfXmB+DC91aKPJyZlUm5qKwbQHYN6aqhV2fuTsyyxBbX5bJS
	 vER8zw8wG6paQ==
Message-ID: <sashiko-outbox-285424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 02/86] KVM: arm64: pvm: Call VHE helpers directly
 from EL1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-3-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-3-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 03:56:04 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: arm64: pvm: mmu.c hyp-mapping helpers and hyp_trace miss
  is_pvm_mode()
- [Low] KVM: arm64: __kern_hyp_va() checks is_pvm_mode() outside VHE hyp
  guard
- [Low] KVM: arm64: pvm: is_pvm_mode() uses inverted
  static_branch_likely()
- [Low] KVM: arm64: pvm: stale !is_pvm_mode() bypass in
  __vcpu_write_spsr()
--

commit 9918f54dc25035c7afbc56c3eba89489e1e204ce
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Call VHE helpers directly from EL1

This commit selects the VHE symbols and per-CPU accessors in PVM mode,
calls VHE helpers directly from EL1, skips nVHE setup and hyp mappings,
and bypasses vcpu_write_sys_reg() in __vcpu_write_spsr().

[ ... ]

> diff --git a/arch/arm64/include/asm/kvm_hcall.h b/arch/arm64/include/asm/=
kvm_hcall.h
> index 5f77a8aa29635..53a165da73bf7 100644
> --- a/arch/arm64/include/asm/kvm_hcall.h
> +++ b/arch/arm64/include/asm/kvm_hcall.h
> @@ -108,7 +108,7 @@ struct vgic_v5_cpu_if;
>   */
>  #define kvm_call_hyp(f, ...)						\
>  	do {								\
> -		if (has_vhe()) {					\
> +		if (has_vhe() || is_pvm_mode()) {					\
>  			f(__VA_ARGS__);					\
>  			isb();						\
>  		} else {						\
> @@ -120,7 +120,7 @@ struct vgic_v5_cpu_if;
>  	({								\
>  		typeof(f(__VA_ARGS__)) ret;				\
>  									\
> -		if (has_vhe()) {					\
> +		if (has_vhe() || is_pvm_mode()) {					\
>  			ret =3D f(__VA_ARGS__);				\
>  		} else {						\
>  			ret =3D kvm_call_hyp_nvhe(f, ##__VA_ARGS__);	\

[Severity: Low]
Should is_pvm_mode() in arch/arm64/include/asm/virt.h use
static_branch_unlikely() instead of static_branch_likely()?

kvm_pvm_is_available is defined with DEFINE_STATIC_KEY_FALSE, so
static_branch_likely() emits an active unconditional branch rather than
a nop and moves the default non-PVM path out-of-line.  With this patch
wiring is_pvm_mode() into hot paths like kvm_call_hyp_ret() (hit on every
VM entry/exit) and this_cpu_ptr_hyp_sym(), non-PVM nVHE and pKVM hosts
take an out-of-line branch on every call.

> diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kv=
m_mmu.h
> index 32392abf2e21c..7f03e0e8a00c2 100644
> --- a/arch/arm64/include/asm/kvm_mmu.h
> +++ b/arch/arm64/include/asm/kvm_mmu.h
> @@ -122,6 +122,9 @@ void kvm_apply_hyp_relocations(void);
>   */
>  static __always_inline unsigned long __kern_hyp_va(unsigned long v)
>  {
> +	if (is_pvm_mode())
> +		return v;
> +
>  /*
>   * This #ifndef is an optimisation for when this is called from VHE hyp
>   * context.  When called from a VHE non-hyp context, kvm_update_va_mask(=
) will

[Severity: Low]
Should the is_pvm_mode() check sit inside the #ifndef __KVM_VHE_HYPERVISOR__
block?

In VHE hyp code, is_pvm_mode() expands to an asm goto static branch that
the compiler cannot fold away even though both paths return v.  Placing
it before the #ifndef defeats the VHE hyp no-op optimization and adds an
unnecessary branch and __jump_table entry at hot callers such as
ctxt_has_s1poe() on VM entry/exit.

[ ... ]

> diff --git a/arch/arm64/kvm/hyp/exception.c b/arch/arm64/kvm/hyp/exceptio=
n.c
> index 7521bddf73e40..8023d30579d0d 100644
> --- a/arch/arm64/kvm/hyp/exception.c
> +++ b/arch/arm64/kvm/hyp/exception.c
> @@ -23,7 +23,7 @@
>  static void __vcpu_write_spsr(struct kvm_vcpu *vcpu, unsigned long targe=
t_mode,
>  			      u64 val)
>  {
> -	if (has_vhe()) {
> +	if (has_vhe() && !is_pvm_mode()) {
>  		if (target_mode =3D=3D PSR_MODE_EL1h)
>  			vcpu_write_sys_reg(vcpu, val, SPSR_EL1);
>  		else

[Severity: Low]
Is the !is_pvm_mode() bypass in __vcpu_write_spsr() still needed?

The commit message says it avoids writing physical SPSR_EL1, but
vcpu_write_sys_reg() already writes only to vCPU context memory via
__vcpu_assign_sys_reg() when SYSREGS_ON_CPU is clear (and writes
SYS_SPSR_EL12 when it is set).  enter_exception64() already calls
vcpu_read_sys_reg() and vcpu_write_sys_reg() unconditionally right below.

Keeping this check adds an unnecessary runtime branch on VHE exception
injection and hardcodes SPSR_EL1 in the else branch regardless of
target_mode.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db73..0cebb55aed3c6 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -610,7 +610,7 @@ int kvm_share_hyp(void *from, void *to)
>  	int ret =3D 0;
>  	u64 pfn;
> =20
> -	if (is_kernel_in_hyp_mode())
> +	if (is_kernel_in_hyp_mode() || is_pvm_mode())
>  		return 0;
> =20
>  	/*
> @@ -655,7 +655,8 @@ void kvm_unshare_hyp(void *from, void *to)
>  	phys_addr_t start, end, cur;
>  	u64 pfn;
> =20
> -	if (is_kernel_in_hyp_mode() || kvm_host_owns_hyp_mappings() || !from)
> +	if (is_kernel_in_hyp_mode() || is_pvm_mode() ||
> +	    kvm_host_owns_hyp_mappings() || !from)
>  		return;
> =20
>  	start =3D ALIGN_DOWN(__pa(from), PAGE_SIZE);

[Severity: Medium]
Do the other hyp-mapping helpers in arch/arm64/kvm/mmu.c and
kvm_hyp_trace_init() in arch/arm64/kvm/hyp_trace.c also need to check
is_pvm_mode()?

kvm_host_owns_hyp_mappings(), create_hyp_mappings(),
create_hyp_io_mappings(), and create_hyp_exec_mappings() still check only
is_kernel_in_hyp_mode().  With CONFIG_NVHE_EL2_TRACING enabled in PVM
mode, kvm_hyp_trace_init() registers the nVHE hypervisor trace remote
because it only skips when is_kernel_in_hyp_mode() is true.

Loading the trace buffer via tracefs then calls hyp_trace_load() ->
__map_hyp() -> create_hyp_mappings() -> kvm_host_owns_hyp_mappings(),
which hits WARN_ON(!hyp_pgtable) and returns true, causing a NULL pointer
dereference of pgt->ia_bits in _kvm_pgtable_walk().  Even if mapping were
skipped, hyp_trace.c callbacks invoke kvm_call_hyp_nvhe() to a
non-existent EL2, so kvm_hyp_trace_init() also needs to return early in
PVM mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D2
