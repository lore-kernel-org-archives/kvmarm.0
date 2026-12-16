Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439705;
	b=euzakNRpWX9Ii06X9M/bEb4IDbottNlO1gXNEXLrbMtz39qQM4liMOF+vBt2Ifuyezma
	 J/BBzwAJVZOxOM72TWdlWQb67AjFXd9IojQ5pnNoEnNUgaVXhlfg5SPEXVXPIxrjBbLiG
	 2T9pJweIaayUb8oDseyFtkgipo93jzSCoYVJfJfInkLYggygLLVapaeIv2WZYVBUqtYpB
	 Z+T02aE91c/tQaKo7mCcganSaw0YOD3YRpve7cM0fmvGLNtyrAMabMINQCNdHXN5Hck9e
	 u4hps4CXFnNHQ3ti2qdAEy6sTEBX6n4UwmtvYH0rN6IgmE8YUZiXd8Bn2iZLQ1HSJ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OJIeX4Mc+IzwIoxP9NOSjgbMVYnVF/jSzFPqfBf+sXo=;
	b=sGOXLXvxiQBPMGKwywWM8GwUmusXYVFl9pehlfzroeXc4BTU2+08fDGBWJ/OvSAJTM2n
	 fga7uRssMXj+6OIr84SUsQiUDQsp6IY1TlyIMnNr18GhK+b93EWezYVFj6vycT1CZMk4D
	 lkVVjxSLsFy2+rP187TM9iEiXCLIaZ4S3G+FUBBclOs4UXoy3HB1UCTyaDzDpHtk1mBrw
	 BD92RINQBCcOpZYQcuWICiKaHLFmpvOwtyUN3F4l0RO4hKwvxlcx7Hu03I4/HtlFIbWZn
	 QPAvbi8D+w2IfERvxSeYv+th0R08nALdQT4kq3zNj+SblNNobDAgykzfrV6V9XaxrIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nohUZVun;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDAE606A331;
	Wed, 16 Dec 2026 16:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nohUZVun
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8060E1F01565;
	Wed, 16 Dec 2026 16:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439704;
	bh=OJIeX4Mc+IzwIoxP9NOSjgbMVYnVF/jSzFPqfBf+sXo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nohUZVunj8LsVdSxeAqV5I6j10ARqRH3ivSLj9tfiZhNE2jqT6VYk8bMsAs7JLQj7
	 vMWS8cow4uPxkbQ2bjxAv1k/bDNRXYfnCZQXv7UzIUwg2GvOr0psE+ZDPXBg6znKGt
	 L1La3yTTFcxxxFM2tqs6e9w54BLafFAT/W3Bz4P2kzmO1yDXL3XtcgGy1bXpWi4oS8
	 kyM/U3wwK2qaR62Tke/o1i3dzFJrBUmCQ1ezxrIoqodBsWzrx6Qw/tSKvC3XHUJ0Az
	 EhiKc06McdJKLp86QDfwtw1sSL544EaPL2rlwxwDv9ButtUn61Nwq7pG4Q4/gql6Ws
	 Ce46RQwtNTIzw==
Message-ID: <sashiko-outbox-273530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/12] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261216161749.161009-13-steven.price@arm.com>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-13-steven.price@arm.com>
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
Date: Wed, 16 Dec 2026 16:48:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: realm_map_protected() discards
  rmi_delegate_range() status
- [Low] KVM: arm64: Does realm_s2_fault_map() need sanitise_mte_tags()?
--

commit 4ba4f1ea4ebeb8dbe21fc01f32eaf442928d0872
Author: Suzuki K Poulose <suzuki.poulose@arm.com>

KVM: arm64: CCA: Add Realm stage-2 MMU operations

This commit defines and registers realm_vm_s2_ops for VM_REALM, wiring up
Realm stage-2 teardown, no-op TLB flushes, RMM-backed range unmapping, and
realm_mem_abort() as the stage-2 fault handler.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 997d4001ca841..35fc3e54f842b 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c

[ ... ]

> @@ -3363,6 +3396,16 @@ static const struct kvm_vm_s2_ops kvm_default_vm_s=
2_ops =3D {
>  	.vm_mem_abort			=3D kvm_vm_mem_abort,
>  };
> =20
> +static const struct kvm_vm_s2_ops realm_vm_s2_ops =3D {
> +	.vm_stage2_destroy		=3D realm_stage2_destroy,
> +	.vm_flush_remote_tlbs		=3D realm_flush_remote_tlbs,
> +	.vm_flush_remote_tlbs_range	=3D realm_flush_remote_tlbs_range,
> +	.vm_age_gfn			=3D no_age_gfn,
> +	.vm_test_age_gfn		=3D no_age_gfn,
> +	.vm_stage2_unmap_range		=3D realm_stage2_unmap_range,
> +	.vm_mem_abort			=3D realm_mem_abort,
> +};

[Severity: Medium]
Can registering realm_mem_abort() turn a transient RMI_BLOCKED during
granule delegation into a fatal -ENXIO exit from KVM_RUN?

On a private fault, realm_gmem_abort() -> realm_map_ipa() ->
realm_map_protected() discards the return value of rmi_delegate_range():

arch/arm64/kvm/rmi.c:realm_map_protected() {
    ...
	if (rmi_delegate_range(phys, map_size, &delegated_phys)) {
		if (delegated_phys =3D=3D phys) {
			...
			map_size =3D PAGE_SIZE;
		} else {
			/* Partial delegation - map as much as we can */
			map_size =3D delegated_phys - phys;
		}
	}
    ...
}

If rmi_delegate_range() fails on the first granule with RMI_BLOCKED (after
rmi_smccc_invoke() exhausts its retries) or a negative errno,
delegated_phys remains equal to phys.  realm_map_protected() then assumes
the granule is already delegated and calls rmi_rtt_data_map() with
RMI_OP_MEM_DELEGATED on an undelegated granule.

rmi_rtt_data_map() fails with a non-RMI_BLOCKED error, which
realm_map_protected() converts to -ENXIO instead of -EAGAIN, aborting
KVM_RUN rather than retrying the fault in realm_gmem_abort().  Checking
for RMI_BLOCKED (returning -EAGAIN) or a negative errno when
delegated_phys =3D=3D phys would avoid this.

[Severity: Low]
This question rests on an RMM architectural detail that could not be
confirmed from the kernel source: can a Realm guest access MTE allocation
tags on unprotected Normal Cacheable (MT_S2_FWB_NORMAL) stage-2 mappings,
and is KVM_CAP_ARM_MTE intended to be permitted for VM_REALM?

If yes, realm_mem_abort() dispatches shared non-guest_memfd faults to
user_mem_abort() with realm_s2_fault_map(), which unlike
kvm_s2_fault_map() never calls sanitise_mte_tags() before installing
Normal Cacheable mappings.  That would expose stale host allocation tags
to the Realm.

Conversely, if Realms do not support MTE, kvm_vm_ioctl_enable_cap() in
arch/arm64/kvm/arm.c does not currently reject KVM_CAP_ARM_MTE for
VM_REALM when no guest_memfd memslot is present.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216161749.1610=
09-1-steven.price@arm.com?part=3D12
