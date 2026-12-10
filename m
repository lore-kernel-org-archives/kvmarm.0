Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892942;
	b=Ag9jSxIATLvOFsur9AvelcdtKP9Zrhwi5ChIdDn6qgHACm8K/Je/hGlhyGPQfnM9YUka
	 MaxaLk/Da8Sk0ftzWYoUOE3BXtPP5SiFUM3GjWmlEg0Dkfxdp1Bm19/dXesfeub7QBpnC
	 Gp9CEWzl1rifAeJu4N/0o3Erl8c8A6k8NA8gpki354MbtasmmWj437Sp5K3wnZfmtCnj1
	 PiKGooLmg1o2mRIHHrM9gGen0Bs5rlF4KgpRp+TCXy/5T0v0oRLC+5wU7jwoGGe3jinrE
	 fw454llzwK8IQwh72TMPqZU+TlgClkVpTmR+s3h6AYHLoeyOfBgsHnag+YnXNM4EdYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892942;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Hbc9yFlJAgWrPDTTyQlJAg1b+eDCXxDoodeg017C84=;
	b=hOA5jD/NAlH9K2sEjyZoqd4SNrve3FFAHfTLQD/UetfrhIS387L5bhAzmsOk12pnbWcs
	 Rj0iq5DA7WGudb4KYcfkveGSZPpe7E++od3JkoDoxj/OkYkVsRAYI8D39+pseMyydmaHg
	 EGKgMTjZygp6Zfcjx003DccnO6JUdpfJ6vEvd0E9OAHQ6nlL8IKdIgdxz/JUjeWlQW10r
	 uyhzqGnOlNiTaqhcTZr4hN0r/Sp+1zEXVTEj2tgPlOg25f8imcKhYZGSLSLTpHCQ/alPq
	 l23HXNYfHvAqCSh/nmNkvvEaZ8kdpnGqS6FQ4XPYtdrBfixUnDOIri1Cfby+GfwCfog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mue2Xqlz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC827606A690;
	Thu, 10 Dec 2026 08:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mue2Xqlz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 382531F00A15;
	Thu, 10 Dec 2026 08:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892942;
	bh=/Hbc9yFlJAgWrPDTTyQlJAg1b+eDCXxDoodeg017C84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mue2XqlzUJjTGSpx4Y8EEiSCqgro2T6WFsRnNTFaH3XRbOjDxqjDZ3oSNOfv7kjuO
	 MkH1gcyQ+qvCd/6vg889fa4ZSgQ6nnjUIRZX0xpgHs+BC3vOCTujo71eoITmryoDMO
	 uPOPBEQrRDwPAOJzoMGTdALQc068itaJkoj1Ap7YdpWO726wPu3w5l/nNbw8S+Xdzk
	 mh8ULjq8G6FKiFIjdiZ5i24D4b4YW9DqsNNLGiTP154XHPUZOPgWg0I2sOIV50oXME
	 PxNEnXDAh18muZuQra/eotNf1UUq56nnrfP1AF+W3QtQZwtYbcmQ5o1Qcup4hnDmDc
	 +WjnAmgrDmF6w==
Message-ID: <sashiko-outbox-260586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/18] KVM: arm64: selftests: Add protected-VM
 library helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fuad Tabba" <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261210083513.2257593-7-fuad.tabba@linux.dev>
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-7-fuad.tabba@linux.dev>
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
Date: Thu, 10 Dec 2026 08:55:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kvm: pkvm_idmap_gpa() exceeds guest VA space when pa_bits >
  va_bits
- [Low] KVM: arm64: selftests: pkvm_guest_init() asserts via unshared
  ucall pool
--

commit 9dd69b3754f7c8a3449b939c0bb1ec79a512fb66
Author: Fuad Tabba <fuad.tabba@linux.dev>

KVM: arm64: selftests: Add protected-VM library helpers

This commit adds library helpers for arm64 protected-VM selftests,
including VM and vCPU boot setup through the identity-mapped trampoline,
ucall pool sharing, a vCPU run loop, and host/guest utilities.

> diff --git a/tools/testing/selftests/kvm/lib/arm64/pkvm.c b/tools/testing=
/selftests/kvm/lib/arm64/pkvm.c
> new file mode 100644
> index 0000000000000..0a6a6b0739d31
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/lib/arm64/pkvm.c
> @@ -0,0 +1,254 @@

[ ... ]

> +/* Shares whole granules, so pages next to the pool are shared too. */
> +void pkvm_guest_init(void)
> +{
> +	u64 granule =3D pkvm_hvc(ARM_SMCCC_VENDOR_HYP_KVM_HYP_MEMINFO_FUNC_ID, =
0, 0, 0);
> +	gpa_t end =3D pkvm_ucall_pool_gpa + pkvm_ucall_pool_size;
> +	gpa_t gpa;
> +
> +	for (gpa =3D pkvm_ucall_pool_gpa & ~(granule - 1); gpa < end; gpa +=3D =
granule)
> +		GUEST_ASSERT_EQ(pkvm_hvc(ARM_SMCCC_VENDOR_HYP_KVM_MEM_SHARE_FUNC_ID, g=
pa, 0, 0), 0);
> +}

[Severity: Low]
Can GUEST_ASSERT_EQ() report a failure here before the ucall pool is
shared?

If MEM_SHARE fails on the first granule covering ucall_pool,
GUEST_ASSERT_EQ() exits via ucall_assert() using an unshared buffer.
When get_ucall() reads it on the host, EL2 handle_host_mem_abort()
injects a memory abort and crashes the test instead of printing the error.

Reporting a failure before sharing completes requires a bare exit (such
as GUEST_UCALL_FAILED) that does not dereference the unshared pool.

[ ... ]

> +/*
> + * The trampoline turns the MMU on, so it runs from an identity-mapped p=
age,
> + * at the start of the last host page of the IPA space.
> + */
> +gpa_t pkvm_idmap_gpa(struct kvm_vm *vm)
> +{
> +	unsigned int npages =3D vm_adjust_num_guest_pages(vm->mode, 1);
> +
> +	return (vm_compute_max_gfn(vm) + 1 - npages) * vm->page_size;
> +}
> +
> +struct kvm_vm *pkvm_vm_create(unsigned int nr_vcpus, u32 features, struc=
t kvm_vcpu *vcpus[])
> +{

[ ... ]

> +	idmap_gpa =3D pkvm_idmap_gpa(vm);
> +	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, idmap_gpa, PKVM_I=
DMAP_MEMSLOT,
> +				    vm_adjust_num_guest_pages(vm->mode, 1), 0);
> +	memcpy(addr_gpa2hva(vm, idmap_gpa), pvm_entry_start, pvm_entry_end - pv=
m_entry_start);
> +	virt_map(vm, idmap_gpa, idmap_gpa, 1);

[Severity: Medium]
Does pkvm_idmap_gpa() exceed the guest VA space when vm->pa_bits is
larger than vm->va_bits?

On a 52-bit-IPA arm64 host without 4K stage-1 granule support,
guest_modes_append_default() selects VM_MODE_P52V48_16K or
VM_MODE_P52V48_64K (pa_bits =3D 52, va_bits =3D 48) as VM_MODE_DEFAULT.

Because pkvm_idmap_gpa() derives the address from vm_compute_max_gfn(vm)
(pa_bits), idmap_gpa is >=3D (1ULL << vm->va_bits).  On arm64,
vm_populate_gva_bitmap() only marks [0, 1ULL << vm->va_bits) valid in
vm->vpages_valid, so virt_map() aborts in _virt_pg_map().

Capping the address in pkvm_idmap_gpa() to min(vm->pa_bits, vm->va_bits)
keeps the trampoline mappable in both IPA and VA spaces.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210083513.2257=
593-1-fuad.tabba@linux.dev?part=3D6
