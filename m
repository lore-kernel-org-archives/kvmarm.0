Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241702;
	b=2l2HRxa6/EkVRLrkFYRFYkSHodo/T8XNQj65/vpx1/rclkH8C0nwu3VDHIoNbya5djEi
	 qXf234Wn8vLtt2HntDcL0zaY/wmfXJrFWGDrMPif908YdlZCZGF8QTEYq3j4l/dK/KzTJ
	 5fJtFTQfGeOmyDVG0M7UMv3qxbz4yA9Y97I1t40VkibJcsyC11xmeBYOqKy13tlfQ09n4
	 bTqUdb47Wukd1E9lzgER2DIrGMwQKsPtssxQyHNlK76K6PqTDxfMyMIstnLKv73Yw57MO
	 DPOQXPJG/Tm9vvv3b7F1+vOThVzDZgzyhUvLWtUiPd3RTm3KBpmlPmEqlIchJxX/NLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241702;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R8HBqX5h2k9sHP5kdimtDyLUqcFX6rXJ4bhnPIl2bNo=;
	b=uyxozMf2U3Gx1djahAox/7hArX/upwrMcxJHhsx5hWxSzxwKTLuWhZlpwNUm90GLnHxu
	 O6dwXgF00r2OP4uOfZymIXwgOExtlwD6ekKlbX1LIv632/Ld+RljG9CXcBpbFl9ic+stI
	 FUKgA7FpFLRsbpaDFNlZ80WdXKLZyN6xfP0t3P8+otFOU2lc+ntoAPKaK4isWd0dnsnM5
	 UJElui/+Wcgq1tDI+k4RwSI565WRuFhJWQMeu9mkvvK2+FV6QDnvM3jIkFyZXvpFvhw9s
	 T3uwZNIwBnYKhTIyGlNc3v4Q8riJj6M65bxCEJjBbLNmlN3wiHx5ZmX6W+bHVd14jew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRwqewH9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DAD606A31D;
	Mon, 14 Dec 2026 09:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRwqewH9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604341F01563;
	Mon, 14 Dec 2026 09:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241701;
	bh=R8HBqX5h2k9sHP5kdimtDyLUqcFX6rXJ4bhnPIl2bNo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TRwqewH97LtDfsHGwPg9+NBWn54mngnXsrkuXmuboYQK23W0UiY3e+yXqk6SslD7T
	 tNXFL2/0zhmQhW/3lO5OOftFZJD1LQfRcJ0hyFfJcYR6ejGATuf15BlpHKFn/jWbNY
	 OHtzHdnDVBE7omS7jBGbOpcK/U2top+qRMTaqd/EKGAEIiPDiX5v4V5bFlLfnBcMvX
	 hQevfdkHDNIaWu4LanMLEouE6ptU7h6N9bFZn9ICcusqzU1mcX7lmtmzuB6XNyWIs5
	 7LIOUO+lb+tHuZv1zJpV3QCzbkZTgPpJ6+o5HZU85BRfox5sFUoAA8scgBlbjfqaBi
	 158Ho4JlPK8qg==
Message-ID: <sashiko-outbox-268211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 02/18] KVM: selftests: Allow arm64 tests to create
 protected VMs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fuad Tabba" <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261214093625.3652669-3-fuad.tabba@linux.dev>
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
 <20261214093625.3652669-3-fuad.tabba@linux.dev>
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
Date: Mon, 14 Dec 2026 09:48:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: selftests: signed %d format for u32 shape.type in
  __vm_create()
--

commit 1667586e41df9c2b4d496afd907f2a3fc6789ff4
Author: Fuad Tabba <fuad.tabba@linux.dev>

KVM: selftests: Allow arm64 tests to create protected VMs

This commit updates ____vm_create() on arm64 to accept
KVM_VM_TYPE_ARM_PROTECTED in vm_shape.type and bitwise-OR the IPA size into
vm->type rather than overwriting it.

> diff --git a/tools/testing/selftests/kvm/lib/kvm_util.c b/tools/testing/s=
elftests/kvm/lib/kvm_util.c
> index d42e201eba763..96c1e70dba3d3 100644
> --- a/tools/testing/selftests/kvm/lib/kvm_util.c
> +++ b/tools/testing/selftests/kvm/lib/kvm_util.c
> @@ -400,9 +400,10 @@ struct kvm_vm *____vm_create(struct vm_shape shape)
>  	}
> =20
>  #ifdef __aarch64__
> -	TEST_ASSERT(!vm->type, "ARM doesn't support test-provided types");
> +	TEST_ASSERT(!(vm->type & ~KVM_VM_TYPE_ARM_PROTECTED),
> +		    "ARM supports only KVM_VM_TYPE_ARM_PROTECTED as a test-provided ty=
pe");
>  	if (vm->pa_bits !=3D 40)
> -		vm->type =3D KVM_VM_TYPE_ARM_IPA_SIZE(vm->pa_bits);
> +		vm->type |=3D KVM_VM_TYPE_ARM_IPA_SIZE(vm->pa_bits);
>  #endif

[Severity: Low]
Should __vm_create() also update its pr_debug() format specifier for
shape.type?  Now that arm64 tests can pass KVM_VM_TYPE_ARM_PROTECTED
(1UL << 31) in the u32 shape.type field, it reaches:

tools/testing/selftests/kvm/lib/kvm_util.c:__vm_create() {
	...
	pr_debug("%s: mode=3D'%s' type=3D'%d', pages=3D'%ld'\n", __func__,
		 vm_guest_mode_string(shape.mode), shape.type, nr_pages);
	...
}

In DEBUG builds, formatting 0x80000000 with %d overflows signed 32-bit int
and logs type=3D'-2147483648'.  Using %#x or %u would format the bitmask
accurately.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093625.3652=
669-1-fuad.tabba@linux.dev?part=3D2
