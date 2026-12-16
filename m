Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439240;
	b=Y+lupaMcK19v7PqroAS5LHke3TLkbVcMP8ezG7d0dr0edMH26tNAfZsIsicNuieErhah
	 P+uneLVg0NK++imzffDGnk8Usmb9LzlbBOjjJfPsTylSuu8mthAN+PzSQ0JkjEX5k86uC
	 YkY38CMcV7ltlpg2stQYr+iH3Ib2EtXwZ6THdnCpLcnphcX98uiYVEIl1LKHNBCvGzgGo
	 RKs3Rjsr4e41dg1zo9Yp+xfiWCA0nUPmJYUuJrMwkOa/rOlDspqDxtnkxk6p0mOiTtWQt
	 Qu3GkKV7Gdl0wG92eAqsswVLz31BrWtg23te3/ODAgxreL6tuGaWd7hOiXn3ENKawdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jq9CmN2123M1J7N4h/FSSoZTa1HHBxuKsaXGPlhyX3k=;
	b=WfTzuw2qiGoRmEZwWzd/cAjkB5skzqz7cSWlwgHFMrufiMwo0JOiOdj2YR/RPX/TWJQM
	 Tfl6ET2kJN8DQuJTrlRBqe5oI+0+zAojvhNfAHyZbjO0/7N25gny8ThhdGhTcFl3Oik9j
	 0MV5dvUFzNaR9qUclM4mZLynRFAhwQ0Z11a+B64oaG49CQdvPuEgbvHeu/b8Uw7IPrmOT
	 yzSdZC5Ut0xg2aPAtLrGSdFvxpfIDLv/Nyn+B02SlJG2spnw2sOsVBNPESQVfZnaAdeNj
	 3XpW57MUZuotF9z/2OA+rD9X8ervZoUWuRGGXHtxOSksxMbtr+W26ESyRYXT6Mb3wig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZE9po6EA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC1C606A31D;
	Wed, 16 Dec 2026 16:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZE9po6EA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8E61F01565;
	Wed, 16 Dec 2026 16:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439239;
	bh=Jq9CmN2123M1J7N4h/FSSoZTa1HHBxuKsaXGPlhyX3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZE9po6EA2AA54T9lpwZchAVHXsfTQ3MW+SFedDioCkM6DowD38QLgzgtA+qB2w9/5
	 BnC5UrgMkO4V6C06BXB3nIX7rfJaLgfKx+TX/84Neck7LJwvOygnzyFvUF7iodA21h
	 rlZ61WDvXS1KR44P4bqhAipdTuHXcuT4rr012zo0KmOUqtMV8ZyyTF6xziAcIlPp8t
	 05zOivvOEXVBdpmaau85uvJId2cyifd8vYUiimy+iS1ndSplLPy4b/lAUTs/ofOpp+
	 3Zf1rp5m/d0iWP1sS5VuLnA3NGYZ7pJuVojq7uLfUFqS7F1YaL5NG+UIxWvq6mmLIy
	 gvAAOYjXeABKw==
Message-ID: <sashiko-outbox-273498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/12] KVM: arm64: CCA: Advertise private memory
 support for Realms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261216161749.161009-10-steven.price@arm.com>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-10-steven.price@arm.com>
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
Date: Wed, 16 Dec 2026 16:40:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: gmem_in_place_conversion bypasses non-Realm gmem
  guards
--

commit d296f3ca280b629415383e76ba7b62c2a4ce05f0
Author: Steven Price <steven.price@arm.com>

KVM: arm64: CCA: Advertise private memory support for Realms

This commit defines kvm_arch_has_private_mem() for arm64 as
kvm_vm_is_realm(kvm) so generic KVM recognizes Realm VMs as supporting
private memory and enables gmem_in_place_conversion.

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
Does enabling gmem_in_place_conversion allow non-Realm arm64 VMs to bind
and map private-only guest_memfd slots?

Because arm64 does not select CONFIG_KVM_PRIVATE_MEMATTR_VM, defining
kvm_arch_has_private_mem() sets gmem_in_place_conversion to true across
all arm64 VMs.  kvm_gmem_prepare_memory_region() then sets
KVM_MEMSLOT_GMEM_ONLY on every guest_memfd slot regardless of VM flavor.

This makes the !kvm_memslot_is_gmem_only(new) check in
kvm_arch_prepare_memory_region() unreachable dead code, so binding a
flags =3D=3D 0 guest_memfd (which defaults to KVM_MEMORY_ATTRIBUTE_PRIVATE)
to a non-Realm VM now succeeds instead of returning -EINVAL.

Neither gmem_abort() nor kvm_translate_vncr() checks kvm_is_private_gfn()
before calling kvm_gmem_get_pfn().  Non-Realm VMs therefore silently map
KVM_MEMORY_ATTRIBUTE_PRIVATE pages instead of exiting with
KVM_EXIT_MEMORY_FAULT, contradicting the commit message.

For VM_PROTECTED_PKVM, accepting flags =3D=3D 0 guest_memfd slots also lets
faults reach protected_pkvm_mem_abort(), which ignores guest_memfd and
pins userspace_addr instead.

Should gmem_abort() and kvm_translate_vncr() check kvm_is_private_gfn(),
or should kvm_arch_prepare_memory_region() reject non-mappable
guest_memfd slots on non-Realm VMs?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216161749.1610=
09-1-steven.price@arm.com?part=3D9
