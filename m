Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387020;
	b=TN6mvZOJA0/RwNKOJpJN+Bv1qfa6lCnV8m/Pjqspn48Mz2nYdTLbhumun6ed3quEtVem
	 sihmDFmE98prQJaJNxmM3Y46UxIkUb0ltjvWg+PFqPJfY/aKn6u/kpp688Jt/lIDYNmVs
	 sr4yTRmOQTiewtd7zQ+jxxN9f2ObjTJ6Mxl/we31hWay/xpWmaAAIN6ugNrgK6e/iTE3i
	 dTUjtPfbH81Q1EI2wKjBNwnGGVc0eHKOb8Np5fotoelBElOjvQHw6agj8AmOACRTA80pn
	 NvbM7Kn5+yNCm+uHBBPUQNgrc+GgMtMn9tGmPq8T89lYw823qYHuSJ4LaQ2omoQW4lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZxNohY2b8h2mXYt4UX0wQU/rgevpCKTENms9n0gN4Og=;
	b=dKZqt19t0Ck9sYgfYFOW4ErzdHOreeA3aLFE6uhsjXjyQtolg+wQBgn7Oke2R04BajoL
	 JPYPa86kzqa/ibp8Ic1xr4fv22olyp31Q63Au60JN1wzUsEYX03FTYK8sfX7sBi3ZqJ56
	 z+Oi3raKRLG0Ilu5Wz92s3LhMi1QZaSKdFqSmP2PPtXPkyJgI6LfiWuL2Tvjj5wsaaDLo
	 Q9Ls8krW2TDp0EHqDymKIilfQrEABf+XZAzNuHh14raCwNYOnWDeB/jk28VZ0K+QhrotS
	 W0MsHAoHUsUCn/ulI7nn3sspSEx/puOribI1DwpexaFgSzCYHDZLXjjjcab7KBvHx1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6s1LVR9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04F0606A322;
	Fri,  4 Dec 2026 12:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6s1LVR9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 369D81F000C2;
	Fri,  4 Dec 2026 12:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387020;
	bh=ZxNohY2b8h2mXYt4UX0wQU/rgevpCKTENms9n0gN4Og=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y6s1LVR9KVx+7mB99Ae7lvF8/wk+xPeCxI+YfWvs+sJvj4oUKyWJIWfs85lbqhXB6
	 ZnRhgr1j7eoJT41cTaqrT07Ph5kNlS43qBHTETNvyiLUY04eNHiQ3wEIinkmO5toKA
	 BN0mAUdyIED7HXUu6ubjcLK7Cra6gFOtpmJEFPnPB5yvtIRATiOBoo1s5/JpDg9uJz
	 ZX7arRpJVFQ1+swBVUsxIN/MuSqAUdkzMpoua4ZRJ/QcMymYA6iZbJo/XnQgQTHg21
	 nVO3UlCRT6mNVx1sXzYDiLM20gWlcB6bR+EFcpAWi8iGoK6vaW4Nq/6vyDGiLBNa4x
	 1I8qbYnXmrfUQ==
Message-ID: <sashiko-outbox-249783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 08/11] KVM: arm64: CCA: Advertise private memory
 support for Realms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261204115725.45272-9-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-9-steven.price@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:23:39 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: gmem_in_place_conversion bypasses non-Realm gmem
  guards
--

commit 2c356668c26ea5656ad67c30240060dbb5dec9b6
Author: Steven Price <steven.price@arm.com>

KVM: arm64: CCA: Advertise private memory support for Realms

This commit defines kvm_arch_has_private_mem() to identify Realm VMs as
supporting private memory, which also enables gmem_in_place_conversion on
arm64.

> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/k=
vm_host.h
> index 3ddeddfacd062..55673d08e3ebc 100644
> --- a/arch/arm64/include/asm/kvm_host.h
> +++ b/arch/arm64/include/asm/kvm_host.h
> @@ -1607,6 +1607,8 @@ struct kvm *kvm_arch_alloc_vm(void);
> =20
>  #define kvm_vm_is_realm(kvm)		((kvm)->arch.vm_flavor =3D=3D VM_REALM)
> =20
> +#define kvm_arch_has_private_mem(kvm) kvm_vm_is_realm(kvm)
> +
>  #define kvm_has_mte(kvm)					\
>  	(system_supports_mte() &&				\
>  	 test_bit(KVM_ARCH_FLAG_MTE_ENABLED, &(kvm)->arch.flags))

[Severity: Medium]
Does enabling gmem_in_place_conversion bypass the non-Realm guest_memfd
guard in kvm_arch_prepare_memory_region() and allow non-Realm VMs to fault
private guest_memfd pages?

Defining kvm_arch_has_private_mem() makes gmem_in_place_conversion true
for all arm64 VMs, so kvm_gmem_prepare_memory_region() unconditionally
sets KVM_MEMSLOT_GMEM_ONLY before kvm_arch_prepare_memory_region() runs.
The !kvm_memslot_is_gmem_only(new) check there becomes dead code.

Binding a non-mappable guest_memfd (flags =3D=3D 0, initialized as private)
to a non-Realm VM now succeeds instead of returning -EINVAL.

On a fault, neither gmem_abort() nor kvm_translate_vncr() checks
kvm_is_private_gfn() before calling kvm_gmem_get_pfn().  The VM therefore
silently maps KVM_MEMORY_ATTRIBUTE_PRIVATE pages into stage-2 instead of
exiting with KVM_EXIT_MEMORY_FAULT.

Should kvm_arch_prepare_memory_region() still reject non-mappable
guest_memfd slots on non-Realm VMs, and should gmem_abort() and
kvm_translate_vncr() check kvm_is_private_gfn()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204115725.4527=
2-1-steven.price@arm.com?part=3D8
