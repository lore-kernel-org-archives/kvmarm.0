Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326459;
	b=yBvYeBL+5WaRbDGgp6ItUiBSBvNYnE8L6hzHN0fT5WDeizidr/uzl5u6IGkNwdvsE5yd
	 iqOwaLOG9UsfZiweX9wcHCm/kHy8D8ycGt0fMFoidOVfaN0pov5nIFyZwCqGbsTSl96aM
	 akX6ukn1HXX6Y+HCBZcaxqX61KnQqgjHxuA8Vc7tbsjlucogW7RLfp3vxUGetW31tKhFX
	 QUbYRuVNlz/980Hp9OfWgAbwhX14Un89gbveICrQZvcXrV+teFo7mKCHKN6YyWhUTmn0l
	 qmRaTdSf/UpMRyMwYtuFqkgvJvQqXHqYMG0NGv3DIj6GZM3v5vHgzBoybcEzWVX5lXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326459;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HUDSeTxAFKMqXT7PlNb9a0Dj/c3dK4SW77RBFE96Mho=;
	b=CcsGcjj40WmAl5o5dJ0GRXN968PuQwwpz+KqbmYId7b+eqMjIABLDE6O/MCi3xMi6ae9
	 cjg32u1XVSPrVzCdIQO8AYSZDv3Sigo+w6aHpYyBcAtkhwyCzyj2VpA3dCGWWfhYefS5d
	 63bvIdnbsWbMxu9ZCzRwUJg4xhJmR9c/bfY5D0X4/pWYoQbZbMLO413b9m1sJIjWY3wOL
	 DzwWvgfN6uBmJn4byrNQ+df0Wl8SCRd21sbF+FxXIBjYETzqh0CNn4XhDBbuKz0CKKXyA
	 ApWlZU1ptTMkeNuaewy6P9trnWpzYVDmaCvsoUOSieNWa4HfciIiyTASGBZzHmeONAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPDomJ0D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB00F606A324
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 09:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPDomJ0D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DCC51F01564;
	Tue, 15 Dec 2026 09:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326458;
	bh=HUDSeTxAFKMqXT7PlNb9a0Dj/c3dK4SW77RBFE96Mho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XPDomJ0D3Kl3tEWTL4Ij14qEQUf2Y8jYWUg2szjWtSQbT/XTzX/GQhZjfNov6dmh9
	 Vlqe+g3rrAj3P3V6jU0OkrrfX+GyV4LFvXwng8a4YfS75WrJEmeITGFBiw3lZglDwu
	 2OhMSS0H3Qzaw07Es+e3AlGiqZZl+gn3ifwF3DiOemYZozFdKgfA6kv05PjFWrZMo3
	 95d5eADWBkUCAD/IAFlvMbrSu8JL88Of4mGKiUp88bDKG7l8KBOEFzYVdxOabIPmd9
	 xdXy/Mowe+NLzbEm44qhd5FN5b0sLEmGeaBQx3/e5mu6BCF+cQlEjP6spps6hbmEU3
	 /X3hncDNjZ7IA==
Message-ID: <sashiko-outbox-270294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] KVM: arm64: Retry a protected guest's fault when a
 pin returns -ENOMEM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fuad Tabba" <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261215091156.2373660-1-fuad.tabba@linux.dev>
References: <20261215091156.2373660-1-fuad.tabba@linux.dev>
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
Date: Tue, 15 Dec 2026 09:20:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: arm64: infinite retry livelock on -ENOMEM in
  protected_pkvm_mem_abort()
--

commit 689d388ed4c89c813e94b99360e0960cbd22adda
Author: Fuad Tabba <fuad.tabba@linux.dev>

KVM: arm64: Retry a protected guest's fault when a pin returns -ENOMEM

This patch makes protected_pkvm_mem_abort() return 0 instead of -EFAULT
when pin_user_pages() fails with -ENOMEM, so that the vCPU re-enters the
guest and retries the stage-2 fault.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db73..82917dc9465ac 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1875,6 +1875,13 @@ static int protected_pkvm_mem_abort(const struct k=
vm_s2_fault_desc *s2fd)
>  		kvm_send_hwpoison_signal(s2fd->hva, PAGE_SHIFT);
>  		ret =3D 0;
>  		goto dec_account;
> +	} else if (ret =3D=3D -ENOMEM) {
> +		/*
> +		 * GUP returns -ENOMEM when it can't migrate a folio for a
> +		 * long-term pin, e.g. while another vCPU is pinning it.
> +		 */
> +		ret =3D 0;
> +		goto dec_account;
>  	} else if (ret !=3D 1) {
>  		ret =3D -EFAULT;
>  		goto dec_account;

[Severity: High]
Can returning 0 on every -ENOMEM from pin_user_pages() livelock the vCPU?

pin_user_pages() with FOLL_LONGTERM also returns -ENOMEM for persistent
failures that do not send a signal to the vCPU task, such as VM_FAULT_OOM
under a tight memcg limit or a folio that migrate_pages() cannot move
because non-movable memory is exhausted.

Because kvm_handle_guest_abort() turns 0 into 1, kvm_arch_vcpu_ioctl_run()
re-enters the guest at the same faulting instruction indefinitely instead
of returning an error from KVM_RUN.

Each retry takes mmap_write_lock(mm) twice in account_locked_vm() and, for
an unpinnable movable folio, triggers lru_add_drain_all() across all
online CPUs followed by MIGRATE_SYNC migration passes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215091156.2373=
660-1-fuad.tabba@linux.dev?part=3D1
