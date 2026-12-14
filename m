Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242081;
	b=OYh/vhkOQvjVLK2Mi2eD5wP8lTisv0eHCVdLUvF3I/k60lnpLqfX7nb69ns6Af7gkSIr
	 qcNyqyesQR8n6LW1hAdG7hVYXlruK+8lr/vo8GkF64KeDWpLTwm8bjIj2CAhJ3JX2Q+R5
	 jz0N4bRVeJcYlEFgFWldz/baWS2Y3UP6Q8q5dfFQU7EJB1lz3LXsJBSzIsoHSEQtAAi7T
	 Q0Fg3an5spPVm626Go/pPtkl4rz3+1Z+Xxj262WuiEzyRycTQHAc2pabRlLwaRqlzNAP7
	 NJjQnA/u03gB5BReNVh5pZffVf0I/ao3CK1WNhDfd8dAvrrVOmZoBNtCq0DpQieJh9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H9Zg7A9NkxT8oQVm1BGt2mZu8/0rMVJlfNoibIneu60=;
	b=hdTPUZLmsKA3CuKX95WCIkyvtcbGInErXTwWxM1Puxk/yNnfRiHAgdFIM0kO71GwvArN
	 3Z6FovR4EgxbrH6dO9r0hU4mLhxaSuRZS5lX1jDCVi5xlg3bUEsP8tJzuU2Q8aMD28nCe
	 aCXGMsQyyykn9vCrQNP/igHffZ2Rs28kxWqE65EynukHI65LeSTb+KrPswpTA0DiDr5Hc
	 uzcOI/RQxRNxmpM0IMEHNogR4bC4DZ4LdMVdjBOcH9ilSIe3tXTjY/Qu4tt/m+Mlg5O2q
	 yARz0xLhqPsZF6hon0rnI0RgO49txM6KN+P7zbuUerr0E7F1OnJrPyV/WlwzB/Ug0kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDDrfwDV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7687C606A31D;
	Mon, 14 Dec 2026 09:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDDrfwDV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B95011F01563;
	Mon, 14 Dec 2026 09:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242081;
	bh=H9Zg7A9NkxT8oQVm1BGt2mZu8/0rMVJlfNoibIneu60=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gDDrfwDVZNNaDDU7EEwnAObqtnbLgMPaBk3irs8+LHctOY2KJfrTyxYsoQaLwWbKO
	 CC0fKObrCMYvSY/j3L6Hp6Ts6gxGKqp0G15yGejrPEIyiQCC00azcnzsUgvTNJb7Ay
	 ZdyDeYDU27bWoJaYCZI2h2kjeJgFPpQ97bxYwmPcw67hfGB8QSlLvN6A2TyALGwysm
	 68bIDk+U9O660C6JEzJJHQK2Op+r/ZQRjEdxplLvUia7jhiFfwnozUK4hZOaQ0AZpm
	 h++mcnwAjkk7Z0Jz/JjdZrUU93+Aq6vI9hXywORbRECZVDpAPNME/GfKXFbk6Ta9my
	 hp+T7BjHc0Nbw==
Message-ID: <sashiko-outbox-268235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 15/18] KVM: arm64: selftests: Add pkvm_lifecycle
 teardown test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fuad Tabba" <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261214093625.3652669-16-fuad.tabba@linux.dev>
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
 <20261214093625.3652669-16-fuad.tabba@linux.dev>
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
Date: Mon, 14 Dec 2026 09:54:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: selftests: unsigned underflow in run_vm() masks
  VmLck drop
--

commit be599f71b38f50d1621073d21eaf72cd789081a7
Author: Fuad Tabba <fuad.tabba@linux.dev>

KVM: arm64: selftests: Add pkvm_lifecycle teardown test

This commit adds a pKVM selftest that creates, runs, and frees more
protected VMs than EL2's VM table holds in random order, verifying that
each VM's memory survives other VMs' teardown and that freeing a VM drops
VmLck by what its runs added.

> diff --git a/tools/testing/selftests/kvm/arm64/pkvm_lifecycle.c b/tools/t=
esting/selftests/kvm/arm64/pkvm_lifecycle.c
> new file mode 100644
> index 0000000000000..87b7e69ce8885
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/pkvm_lifecycle.c
> @@ -0,0 +1,107 @@

[ ... ]

> +static void run_vm(struct pvm *p)
> +{
> +	size_t locked =3D pkvm_host_locked_vm();

[ ... ]

> +	p->locked +=3D pkvm_host_locked_vm() - locked;
> +}
> +
> +static void create_vm(struct pvm *p, u64 tag_val)
> +{
> +	p->vm =3D pkvm_vm_create_with_one_vcpu(&p->vcpu, guest_code);
> +	p->tag =3D tag_val;
> +	p->locked =3D 0;
> +	write_guest_global(p->vm, tag, tag_val);
> +
> +	run_vm(p);
> +	TEST_ASSERT(p->locked, "VM %lu pinned no memory", tag_val);
> +}
> +
> +static void free_vm(struct pvm *p)
> +{
> +	size_t locked =3D pkvm_host_locked_vm();
> +
> +	kvm_vm_free(p->vm);
> +	TEST_ASSERT_EQ(locked - pkvm_host_locked_vm(), p->locked);
> +}

[Severity: Low]
Can unsigned underflow in run_vm() mask a drop in VmLck during vcpu_run()?

Both locked and pkvm_host_locked_vm() are size_t.  If a kernel bug unpins
pages during vcpu_run() and VmLck drops, adding the wrapped difference
shrinks p->locked so free_vm() still matches at teardown.  On the first run
in create_vm(), wrapping from 0 also passes the non-zero p->locked check.

Similarly, locked - pkvm_host_locked_vm() in free_vm() wraps if VmLck
increases across kvm_vm_free().  Asserting after >=3D locked in run_vm() and
locked >=3D after in free_vm() would catch both directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093625.3652=
669-1-fuad.tabba@linux.dev?part=3D15
