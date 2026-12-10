Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902015;
	b=fJg9dx+x7j2voJyGpANtqdXVojbarAZUDJ1oKu34XTnE7/avNHkttE653UUQM96UihL0
	 3GbJmvOugaeQ3SnS2TvdbwgvLp5WimeGOd/fywOea105Gmrg5fIeQEKkpCxn34iK+DlAD
	 i5sN1FY/ztORD3SCyd7LSi66tkTnIEup1n1rDl4RMPhDD8qRzvzLSo3D+il9J4HYfOUsP
	 KPWUndApn3ooz7ipSVr6uijrR/9744GYbCbjk/DCuk+PctW0mVYiOpxJK56vULGmLHlwF
	 x6o0inxssCai0yB91ol+Pvn4jYafgs5tXcdL9M9rh5UaJ+ydYowuwl3yFC728mIfoNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SG/W8ITpRoENTjYmvM7iC2tAyrYEFF2tLwDYEGgN+W4=;
	b=ftlAE7dFsDsoa5UBHA06WzaonBNGpYf/T44I8eXpRZ+Z2l+U7R+cQk7kfuigxILQAE35
	 u4MIOW0U2FlFwlCzjC19g+/ddj75dZViiV4w7nxNf0XISj2asynLsXg/bY02GUxz4XRlu
	 qujn51BVYDn6R176om0qjermkjis3dJS0vpzUiqb7xq8DHM7knSiFrCjutFxaZYNCZX4q
	 MWtrBzYe7OK/HLmy58zP5+WY6lXSgJIdBijWZ2j5kF1zBJM/bJWufmn6lSv35FXOiBQ70
	 1C/FfCFuKgA549Bx573Q9WWh8Y20L2IJ/3j02wIqck20zzQP34aOrbf62a48lANv0hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqgqVqrK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E12B606A680;
	Thu, 10 Dec 2026 11:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqgqVqrK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0656C1F00A07;
	Thu, 10 Dec 2026 11:26:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902015;
	bh=SG/W8ITpRoENTjYmvM7iC2tAyrYEFF2tLwDYEGgN+W4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VqgqVqrKJTSAUPjTPuYQUE6ANgxb2ATrlv+Ra4tDJA60F27WYS9gtHJVhGHeKeF4y
	 CmhM4rIDxm72MMZ8RkWUaTj28O1ooiyOjJ+IplTygJ69rPjhW7YoW6e4u2E83Tw0/r
	 XDqXu3tNhYY352561ihhGTLwwmfFa+gZy3CQrC+RTrasR1ppKmLN6LyfvLOUuvwBNb
	 3p+BTpwkNS/0wkOf2YkMEmJrbB6sqQfqo5NhMDxq5c0t3Q5S1VsRrZKJz0xHYpu43V
	 ptPMNX/Ute1v6qi8weCVt9ioTPsx6hHzCrr4Uo3LUQkNz+u/p1HBbaQicnLLlXm+LB
	 U2MveqxKluNZQ==
Message-ID: <sashiko-outbox-260906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/11] KVM: arm64: CCA: Advertise private memory
 support for Realms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261210110722.31693-9-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-9-steven.price@arm.com>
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
Date: Thu, 10 Dec 2026 11:26:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: gmem_in_place_conversion bypasses non-Realm gmem
  guards
--

commit f07cf83458fcfcf458b5d19733e6cbdd6946cbb8
Author: Steven Price <steven.price@arm.com>

KVM: arm64: CCA: Advertise private memory support for Realms

This commit defines kvm_arch_has_private_mem() for arm64 to return true
for Realm VMs, which also enables gmem_in_place_conversion in generic
KVM.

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
guard and let non-Realm VMs map private guest_memfd pages?

Defining kvm_arch_has_private_mem() sets gmem_in_place_conversion to true,
so kvm_gmem_prepare_memory_region() marks every guest_memfd slot
KVM_MEMSLOT_GMEM_ONLY.  The !kvm_memslot_is_gmem_only(new) guard in
kvm_arch_prepare_memory_region() then becomes dead code.

Binding a non-mappable, private-by-default guest_memfd (flags =3D=3D 0) now
succeeds on non-Realm VMs instead of returning -EINVAL.

Because gmem_abort() and kvm_translate_vncr() call kvm_gmem_get_pfn()
without checking kvm_is_private_gfn(), non-Realm VMs silently map
KVM_MEMORY_ATTRIBUTE_PRIVATE pages instead of exiting with
KVM_EXIT_MEMORY_FAULT, contrary to the commit message.

For VM_PROTECTED_PKVM, binding a flags =3D=3D 0 guest_memfd also succeeds
even though protected_pkvm_mem_abort() ignores guest_memfd and pins
userspace_addr instead.

Rejecting non-mappable guest_memfd slots for non-Realm VMs in
kvm_arch_prepare_memory_region() and checking kvm_is_private_gfn() in the
non-Realm gmem fault paths would preserve the non-Realm restrictions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210110722.3169=
3-1-steven.price@arm.com?part=3D8
