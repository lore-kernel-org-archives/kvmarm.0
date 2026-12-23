Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000200;
	b=4DNku3BfsfMPIWl/7alKcX2TmgTZDH60kmLptfsepVTKK3F882HZVscc7lxDyP9TPZOA
	 u0S7LUqNyelODO53RzskC9+Pcfv26HGvhSfM6OtIbzF/Yso4t/AvvDvpFaiVKvobSo86z
	 YS0FzZ4AjqyRd0NopjZmNfFANmIB+e6R8USCEFPQOk18BC4s+Kvb0V6Mhb8NXMbud6YM9
	 wzqXxYNcNMaOWjdwntu/Qcp5JaJmxX2Fq2ZKjvFQk9QpOk0NhsPwwm8W7D7NFktIIE/q0
	 F3FZ1swbG6O8HnzUg7DOJqIxVPS5wNKgSzRzlvy6y9OVbySmM2tIvv1KKQHSIR0/Kqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000200;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sIH/wRJmCTn0IhBlHyWMNUJDIe08Hxb7s4hKHMaHKVQ=;
	b=Sc2MJ2ionpAiGIBf6jM7PJGEo4ptQBNsEyIzltJFY96Pc1qIt2x3ePKymDmk0bfPU3zH
	 /CmxtyCCEVpzCDSiudwix8lT7cI+wHiVStxLNKNcSmY1hF+xatOjnImQxIoxb28zDiBkf
	 7zAocsCpjCvfwljEMloqrQiiPsSiRRXYZq1R8WK911QGPRKU/yGK0z2yBan5KuBA1qDZD
	 e3cDuU++JYCFk8xuUP0EnP2MHmrWE9ZA7CbUzCj852sgk0k58xqbce8q53xOI+HDlKh2K
	 0MKrSmmt2/ICEzLSkHDmYJ/Nhriz6HbyBHMAY8g+LvgsZmBYCyfEGONiEOpbO+InS+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLFphHFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499E1606A68A;
	Wed, 23 Dec 2026 04:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLFphHFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FA781F000DB;
	Wed, 23 Dec 2026 04:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000199;
	bh=sIH/wRJmCTn0IhBlHyWMNUJDIe08Hxb7s4hKHMaHKVQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YLFphHFjqqInol6b4D5eAPzxWsL7JiXP9xhNw+N0B2RJ+EO7cwH45NMJTrYkhMsae
	 5AHoWwn7xjbxajUxXImSV72AOkeM3luVfWMmnBlPbKJXGRgWIjaXBwfs38QG1PezGK
	 Mfn0ivGnlXH9zWBDsFRkm7GsB7zvu19nF+6smRjbwdzG0s4YqgSQ+rK1ILPhtheDz7
	 BvixUk73baYcNl6P6xmz1J8/XJFSY0SIJM0Z+g1rJ55tNwcW9OJtsnuoruEzGrWxug
	 TBVEGnRnjmYraX7TNEDQti2674+1soB6AB9seeACV0eotPTx3A6vo/sO2cQp/feL7N
	 8r5qYPzUhS90g==
Message-ID: <sashiko-outbox-285491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 56/86] KVM: arm64: pvm: Treat GFNs as young for MMU
 notifier aging
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-57-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-57-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:29:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: arm64: pvm_age_gfn() returning true blocks reclaim and
  causes TLB storms
--

commit 7ae16216c901b8524c4fd5be1ae3e8df25a33cbf
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Treat GFNs as young for MMU notifier aging

This commit adds pvm_age_gfn(), which unconditionally returns true, and
wires both pvm_vm_s2_ops.vm_age_gfn and pvm_vm_s2_ops.vm_test_age_gfn to
it.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index c7a9cd5fc553f..f27db40edf508 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2483,6 +2483,12 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fa=
ult_desc *s2fd)
>  	return ret =3D=3D -EAGAIN ? 0 : ret;
>  }
> =20
> +/* Shadow indices are guest VAs; notifier aging by GFN cannot cover alia=
ses. */
> +static bool pvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
> +{
> +	return true;
> +}
> +
>  static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
>  			  struct kvm_s2_fault_result *result)
>  {
> @@ -3530,8 +3536,8 @@ static const struct kvm_vm_s2_ops kvm_default_vm_s2=
_ops =3D {
>  static const struct kvm_vm_s2_ops pvm_vm_s2_ops =3D {
>  	.vm_flush_remote_tlbs		=3D kvm_vm_flush_remote_tlbs,
>  	.vm_flush_remote_tlbs_range	=3D kvm_vm_flush_remote_tlbs_range,
> -	.vm_age_gfn			=3D kvm_vm_age_gfn,
> -	.vm_test_age_gfn		=3D kvm_vm_test_age_gfn,
> +	.vm_age_gfn			=3D pvm_age_gfn,
> +	.vm_test_age_gfn		=3D pvm_age_gfn,
>  	.vm_stage2_unmap_range		=3D kvm_vm_stage2_unmap_range,
>  	.vm_mem_abort			=3D pvm_vm_mem_abort,
>  };

[Severity: High]
Does unconditionally returning true from pvm_age_gfn() permanently block
host reclaim for PVM memslots and trigger spurious TLB flushes?

During reclaim, folio_referenced_one() calls
mmu_notifier_clear_flush_young() -> pvm_age_gfn() even for idle PVM
memslot pages.  Since it always returns true, folio_check_references()
never reaches FOLIOREF_RECLAIM, pinning guest memory until OOM.

Because arm64 does not select CONFIG_KVM_ELIDE_TLB_FLUSH_IF_YOUNG,
kvm_handle_hva_range() also flushes remote TLBs whenever pvm_age_gfn()
returns true.  Each scan therefore runs pvm_tlb_flush_all() under
write_lock(&kvm->mmu_lock) with no PTE changes, stalling guest faults.

This also stops MGLRU lru_gen_look_around() from exiting early, taking
write_lock(&kvm->mmu_lock) across neighboring PTEs, and causes
page_idle, DAMON, and khugepaged to treat cold PVM pages as referenced.

Returning false when GFN aging is unsupported, as protected pKVM does in
no_age_gfn(), avoids pinning memory and spurious TLB flushes while
kvm_unmap_gfn_range() still preserves correctness on eviction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D56
