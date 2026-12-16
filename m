Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415778;
	b=maS9lC3SGE2Q8n+SLV3YWEwYH+qfcuoKUj4KSavzk5JxI7LMIJjkbOKMIOGmln52XYNY
	 GaBzWReMoJ7TjPqRarOhTGkoeKNyBw8M0q6pMT3tFXkvtO8h+RPJ8vCP3h6MR48nMlxEY
	 FO96TPscHh7JFIq9vbWDz7gBDtAVdwNRstpUSAv+qYg670KP9LFUz5NC9LmYAHd8w8JLR
	 NmNG4yOfiOR45E+vnNNf5joLttkNNBm4EcFMCksjNKJPAh+6OQcE0TGaShrIemHyjyuP1
	 DSZPPFvF/tVY8adgNDHbhGihQqGeuKtJ/JzIqOWEDggueu+JFVt4AaO5H735rhB48NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QfS4+hOLc18WJVTMhCluHFDGfVGSBXDpJux31TpU1tE=;
	b=MQq9VOdb8HtpRQpXhmdPACpMhIYawaUofOVGyTOhf26FYQ6ARnwIYULrBdRD86M5l4Td
	 TpiMg+sIg/GFWP6C4tZzWVD5tdMSxEC1krt8bdpzfe9GXm9DlHZrwS8YW0hzNeT6EChrh
	 ERqWb+Q/BRYepzgQCBJ5Y7M9s+Norox5FoHDsHmyBJkxKT9ymoBpfB1Vd2k3/cOx2MUZ0
	 rY2B0TDx/K8wN+iXzeYQi6tuOa8WyX11fS1IGuBBVwmVgNmTBHtsIDCpHHp9zNPMQjVc8
	 aYbgm8/V28mUpc33/VjGkmYGor2cxk5VxMAUYWSJNlXqPuqwDbZ3w+mBxs1OuatcRwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XrCIY/cH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E16606A31F
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 10:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrCIY/cH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6466E1F00936;
	Wed, 16 Dec 2026 10:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415777;
	bh=QfS4+hOLc18WJVTMhCluHFDGfVGSBXDpJux31TpU1tE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XrCIY/cH10E2ko34TEaPwfAxjLjIobBc89l4t6qlUlUwjRvK9Pca4ImpwHuSkRfRB
	 0fVlOJYtOtZYvFissb9FaeMpDGR6NF7ihDhgRSA/an8i+s4/AqkvIpNtXcUOUzFuqV
	 zaRZ8LC0Zc896+5bGLEHXblw0rvetAxdmdSLJwD8216REXUJlynKtAeUHupat8jzBq
	 URvEzXnTrFQYGS7mleFoq3RJCW2FJF54Wc/CJsiELGmXquNh9H/VtK7vBQkFmGQvMn
	 rCM/6IXo0q6lxxdouHP+aNjXaSpC7mGcqgs8xSqtUBdkPi53C6CDUFdBirfmJdW+6E
	 jhFBYO0F9ykRg==
Message-ID: <sashiko-outbox-272711@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] KVM: arm64: vgic-v2: Check VGIC model in
 __vgic_v2_perform_cpuif_access()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dan Carpenter" <dan@pereq.eu>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261216-vgic-v2-proxy-v2-2-2f9b7b54a699@pereq.eu>
References: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
 <20261216-vgic-v2-proxy-v2-2-2f9b7b54a699@pereq.eu>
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
Date: Wed, 16 Dec 2026 10:09:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: inaccurate commit message and stale Fixes/stable
  tags
--

commit 68de7795fe333e3fc129f09ff72327ec71c3c1bb
Author: Dan Carpenter <dan@pereq.eu>

> KVM: arm64: vgic-v2: Check VGIC model in __vgic_v2_perform_cpuif_access()
>
> The v3 version of this function, __vgic_v3_perform_cpuif_access(), tests
> the vgic_model so this v2 function should test it as well.  After my
> previous commit this test should never fail, however, it doesn't hurt to
> check.
>
> Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dan Carpenter <dan@pereq.eu>

[Severity: Low]
Is it accurate that the new vgic_model check should never fail after the
previous commit?

Commit "KVM: arm64: vgic: Set the GIC addresses to VGIC_ADDR_UNDEF at VM
creation" initializes vgic_dist_base and vgic_cpu_base to VGIC_ADDR_UNDEF,
but leaves vgic_model at 0 for VMs without an in-kernel VGIC.

kvm_hyp_handle_dabt_low() gates __vgic_v2_perform_cpuif_access() only on
the host-wide vgic_v2_cpuif_trap static key and fault attributes, so valid
Stage-2 faults from those VMs still take the new early return.  The
previous commit only ensured vgic_cpu_base would already reject them.

Also, since the v2 note says this patch no longer fixes a runtime bug and
is just hardening, should the Fixes: and Cc: stable@vger.kernel.org
trailers be dropped?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-vgic-v2-pr=
oxy-v2-0-2f9b7b54a699@pereq.eu?part=3D2
