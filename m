Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339278;
	b=C3yj8r9iCx6T4cGRoVSDnvKb5Mu49nLiHEXbU+slDzto6zVA/gs/BVcT+RCISoF99D3u
	 lFfpJuHgi86RvaNvvvpEJPTSIq1VtGRbwYHxZsxuRLVL10Bg/UdZC1pb1DKbb/PpCBK+U
	 LntZyb3eKq8IFDr2xvG9eoGiVQ6mEHM5O5cLUdiE2gjnVpG1reaSSsT79ouKuSojXVIVE
	 KBsGScDHZ3qhobYXUqGe0ZSCIAJ31+kGY99GdR+9dH9GCUec2EmD0NINWBZwJzaLWmLin
	 Z+K91vxMr6ieLXXKr650VOit+S0iwdAQvxId67lwYsYlbi7a/Et4MJ6p3QyNY3N/vgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339278;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9fmtjt+uvg6BXLaS6R9a8xul0QdDIoWIi9WiFzjNxB8=;
	b=DnTBbYs+t6HXWjkohL9pTBAbUaR6qGPfzpXxZCnA+IxZ4nFLQ4GWCiO0JWWjyJNvgDop
	 ddcA2uMsQeQbo9ZrNtdH9w4uzgEVfTeMv8mz/3TK5pTgMKyyzdIvf9M0JjdeN3Zk1xOME
	 uQTmZbzw21noLZREGtr1lVINvJBiWY9aFWI5F1t5zNyffIVafHGCSkibQEcIaxJ+oC4pS
	 xCrg4dctAgt9QIfHfh1tIef9ErWFCez4kj4apg7FLzEXzH5KeHy6RhS+H+mXmqhAwc1KZ
	 fO23dXrNeHR+em0qU9Dutmd218oZD4JlDhv2xcGvJwfE7L0jeNPF2hWB/ks5ZiqohMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqZqz9uQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A71F606A31D
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 12:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqZqz9uQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 142E41F00936;
	Tue, 15 Dec 2026 12:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339278;
	bh=9fmtjt+uvg6BXLaS6R9a8xul0QdDIoWIi9WiFzjNxB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oqZqz9uQ214LSS8EJp1IhXS4ABxm6ubOZCEba61foOnebyIrtZXv5JktQxFQrqhjh
	 djoS5O0PoitZnhEy4flPuvuWrYAJUGRg5B+nIP5T6xjZ1E72lYPmGDXV32gXkt8zqW
	 4n9AWXSPhWynBXHC+RQPXl4sm5ZJnN2+347aFOY9hBhr9ixvn3z97L5dI38xENSKUk
	 nzYFH1Xjhscq1Y3/F6xwgQqFS+uC/djGDDDOaBKk/CTL+UB9x9h6pbqh5XwC+wEw81
	 BQgMUwwcp/xUHkeND8LYK1+8QMJuHfNNHnXqzlNb/KhSZNGvYbP3bJhawQVdRqNt/w
	 JTWB2nz/u3lBw==
Message-ID: <sashiko-outbox-270620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] irqchip/gic-v3-its: Work around GIC-700/700T/720AE
 VMAPP errata
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia He" <justin.he@arm.com>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261215124701.3374208-1-justin.he@arm.com>
References: <20261215124701.3374208-1-justin.he@arm.com>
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
Date: Tue, 15 Dec 2026 12:54:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] irqchip/gic-v3-its: missing Fixes trailer for commit
  80e9963fb3b5
--

commit a257c1e69220da7b092ec60dc54e921bade8d814
Author: Jia He <justin.he@arm.com>

> irqchip/gic-v3-its: Work around GIC-700/700T/720AE VMAPP errata
>
> GICv4.1 defines VMAPP {V=3D0} as self-synchronising, so the driver does
> not follow it with a VSYNC. On GIC-700 (erratum 4850137), GIC-700T
> (erratum 4860755) and GIC-720AE (erratum 4860751), the ITS advances
> GITS_CREADR without waiting for the Distributor to complete the unmap.
> As a result:
>
> - the virtual pending table can still be read or written for some time
>   after a VMAPP {V=3D0, Alloc=3D1};
>
> - a VMAPP {V=3D0, Alloc=3D0} and a VMAPP {V=3D0, Alloc=3D1} issued on dif=
ferent
>   ITSs can be reordered, leading to spurious VMAPP_NO_MAP errors.
>
> The erratum requires a SYNC or VSYNC on the same ITS after the VMAPP.
> Use a VSYNC: on affected parts, keep the vPE as the sync object for
> the unmap, so that the driver follows it with a VSYNC as on GICv4.0.
> The driver waits for the VSYNC before unmapping the vPE from the next
> ITS, which also takes care of the reordering.
>
> This VSYNC was removed by commit 80e9963fb3b5 ("irqchip/gic-v3-its:
> Fix VSYNC referencing an unmapped VPE on GIC v4.1"), since the
> architecture allows a VSYNC to a vPE that is not mapped to generate
> an SError. The affected parts do not report an error in this case.
>
> No fixed revision is currently documented. Match by product ID and
> implementer, leaving the workaround enabled for all revisions of
> these products.
>
> The additional VSYNC is only issued when unmapping a vPE; it does
> not add overhead to the normal interrupt delivery or vCPU load/put
> paths.
>
> Suggested-by: Marc Zyngier <maz@kernel.org>
> Signed-off-by: Jia He <justin.he@arm.com>

[Severity: Low]
Since commit 80e9963fb3b5 ("irqchip/gic-v3-its: Fix VSYNC referencing an
unmapped VPE on GIC v4.1") exposed these GIC parts to the errata and is a
stable candidate, should this include a Fixes tag for stable tracking?

  Fixes: 80e9963fb3b5 ("irqchip/gic-v3-its: Fix VSYNC referencing an unmapp=
ed VPE on GIC v4.1")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215124701.3374=
208-1-justin.he@arm.com?part=3D1
