Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023309;
	b=NBudpg8lPLz1CgAqhTYMdw55zCmLFa4XFE3xLkUKijJG5b/DzG8hA+N5WjFBtiUjDOTq
	 vid/C8ifzDOtM0aL8Cp8ROLOMBa3Of53CIadoRVvrC6V7bC6cUQfop/BBlMWtNWSbB24W
	 TUhTy6y11sGHgM59CExzHN6ZwzTulHVhDcnlub3qL3ukyf0fYrajNxA+GhdvPB2mRiVMb
	 RYiQ/eI8xwvW20/0cQzpUD0lfzL8F339jRJDt0GARdCO6iS35RLI0y7RAofJteVV5dkJt
	 jzQ01dPM/bUpeofuDtzTa6jokAAQoW5TLEc0vDaWgFZteQpX+2WqDKEaR0/lxYng81w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fiExh0lDZdtx34A59fE4b/gfhOdQWfOfLqlEDB0KF30=;
	b=FiIzzNqFyaYN6iQmLsswahTUTCNs0YNe4BruwjJBsrKb7ynJVM+QeTdocH7iLIy0jWX3
	 WIQ70Tf0ZvC1nSlU9OYaZqiq7t/xRvfubq7w0iFPI7Bz0O1rEIwapAmsW4GLHuMIn8n9j
	 9vvz5KTTTEMYn1i5VpjAt/2/9CalK91RmMmQnucOrMgeI0umAKh3ivwmquwcwHdOpFzZb
	 cAnCr69kz0++/OigAq7YfIEdZ32WN/dga/ibnkyQwdbsI9OvQcpC0mQHt8v3Svc/5UQHp
	 M724E9uFIMZ5lrc7bUG0b06ZK612izIb/rqCoW6QUU6mRVS2Pf+44x8G/v8ihrOnO5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=few4+5zi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0929606A31A;
	Wed, 23 Dec 2026 10:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=few4+5zi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E392E1F000D9;
	Wed, 23 Dec 2026 10:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023309;
	bh=fiExh0lDZdtx34A59fE4b/gfhOdQWfOfLqlEDB0KF30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=few4+5zi1wnfmfaw6kTL+Qyow9gBrmoW3qnYh3+mZSk5KyBq4OACHVhBQ0KVhSZ9V
	 EEMbiiYlm9pSPitiMBzXAVoAbtH8tnAjNT5Rs2Rynz80GJA1VFKqqwJ4mkUnLAESQP
	 upRuHjeuYcXd5MjTb9v8NlDL2rgrpjjJGRZgXLtanoB7/zR7quES4Z3D+OKNNUa4KV
	 x6KhLSJgs1BYh1j2uCpORC8jVwTcL6J0+6agY0pAyvFktOH3JxzudCy9tFtqnOjvMn
	 PUTej9WJHn7cvKSmIoMDGPh5kNWT3ZGosu9hceojMykzZlofDvNfbwZusQU3f2w1fU
	 Vc+5cCVQhIqVQ==
Message-ID: <sashiko-outbox-285941@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] KVM: arm64: Hide AArch32 ID regs for NV guests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Like Xu" <like.xu.linux@gmail.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223104442.76038-2-likexu@tencent.com>
References: <20261223104442.76038-1-likexu@tencent.com>
 <20261223104442.76038-2-likexu@tencent.com>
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
Date: Wed, 23 Dec 2026 10:55:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: missing Fixes trailers on AArch32 ID register
  bug-fix commit
--

commit e58ffd8d8fbfd6b93479bc820756d1bf6914dacb
Author: Like Xu <likexu@tencent.com>

> KVM: arm64: Hide AArch32 ID regs for NV guests
>
> NV guests are AArch64-only at all exception levels, so KVM advertises
> ID_AA64PFR0_EL1.EL0 as AArch64-only even when the host supports AArch32
> at EL0. However, AArch32 ID register visibility and reset paths still
> follow host 32-bit EL0 support, leaving AArch32 ID registers non-zero
> and failing the aarch32_id_regs selftest on 32-bit-EL0-capable hosts.
>
> Treat AArch32 ID registers as RAZ/WI for NV vCPUs in
> aa32_id_visibility(), honor sysreg_visible_as_raz() in
> read_sanitised_id_dfr0_el1(), and gate ID_PFR1_EL1.GIC finalization on
> the VM's ID_AA64PFR0_EL1.EL0 feature instead of host capability.
>
> Signed-off-by: Like Xu <likexu@tencent.com>

[Severity: Low]
This fixes pre-existing bugs where NV guests on 32-bit-EL0-capable hosts
expose non-zero AArch32 ID registers.  Should this include Fixes: tags for
the three affected paths?

  Fixes: e891432cf717 ("KVM: arm64: nv: Advertise the lack of AArch32 EL0 s=
upport")
  Fixes: c118cead07a7 ("KVM: arm64: Use generic sanitisation for ID_(AA64)D=
FR0_EL1")
  Fixes: f4626281c6bb ("KVM: arm64: Don't advertises GICv3 in ID_PFR1_EL1 i=
f AArch32 isn't supported")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223104442.7603=
8-1-likexu@tencent.com?part=3D1
