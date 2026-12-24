Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081780;
	b=hMHBsdStJJ1LVziaEes79p3yIKaK6b0yPnNWABcMD+iSsBMAi0Z1O3oKrirXzfBf3jSw
	 ClT9PKmJ0izw1/XeGbJgMAodDiI7FnIkoSzxuVkjqYPbJ2c1Zk6Oac8gbqi70NszcREdN
	 oYxW4PsaBnpz+MNhq3lFy7Lbavx8VMhd9jVva5SAQqVaz+gT3E9K7tC9d8m9EFtMmXwAh
	 7jrs6yESzz3er4ODZf6pIOdRACxV0FHdzA1lGz0W0T5sdMcKohvskERxSlbPbrgntKfaT
	 smGLic8cWdyH5UO/U0m1AtJmX31ffLQWCdOaVGtvga5G1jRj38htfndsIJBF+mIX3bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Iu84MS+xjEGeHAfB6NXdNUzvkA/Sivzc9xlUJovwuyQ=;
	b=ow6RbnQwc3nT7NzxL65Fg9MtwJWTHEJgHR4DUwGMepp/Ok4wOgaMkd82IRw9Q7TJhPWX
	 Sin2L5rjBRCPYgXTHCwtGtGvDqX/j8F8LxkkAAwY7ZjJH/pLTXz9bEkUV+Pa0kk9tekOk
	 n03dVSQ5IVn1WPnKychvCregfKJFkbobXRr8IahPCOp0UabyLK/Y3iVrBgMpm81ngBsiV
	 9Vpdds/uH7JS6ngUexMgJ+NCQ2/LaRSE7kBkpry4TAOnPsohDm2cIX47MTN2ONJRRmi+5
	 828kzoyNVXG/UFnXj/Mb8uLwvsdw3dZ7ihRZTjoM4+ymXa/XGOHPHrvPDZI2BQvUBHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWlXDvNE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06081606A31A
	for <kvmarm@lists.linux.dev>; Thu, 24 Dec 2026 03:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWlXDvNE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50E2C1F000D9;
	Thu, 24 Dec 2026 03:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798081779;
	bh=Iu84MS+xjEGeHAfB6NXdNUzvkA/Sivzc9xlUJovwuyQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mWlXDvNEg0ukyXvWL9ejV/+1yrwAMi86Y12Zjiw3+T1RHtOIMo17HdMT074JezYj4
	 wX8fewbqWnYEzkBCM0EDcOHOGmkjG7HVB0QotOZWwLkqcc9IvxbA1hON59oQwVtcPD
	 phgR5ixNK4nPpJgFHPgPf6PXN58rLqrvltx0aJQhk3U2qPoWBTOQHdCk2OzY7aEpWR
	 26Zzm6jRs5W5/4kpLDv1bt465WSigNbGDDKC1vohmN7vJfvbWnhmur7cLemWFVduAY
	 x8sbqZl292NDtaayvlE6WFhOfQ57ZL5WDAN/4xzTTh2uFpZzIMJSCr0GwALMWzBQbH
	 FavAqWgEnjKYA==
Message-ID: <sashiko-outbox-286791@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] KVM: arm64: vgic-v3: Check VCBPR in VMCR, not in the
 guest's operand
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Hao" <flyingpenghao@gmail.com>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261224030239.65282-1-flyingpeng@tencent.com>
References: <aywlEY8K6JjbMtHb@kernel.org>
 <20261224030239.65282-1-flyingpeng@tencent.com>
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
Date: Thu, 24 Dec 2026 03:09:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: arm64: Author and Signed-off-by email mismatch left
  unfixed in v2
--

commit b7c48eb02136e3c7aa351613d2fba6f135af52e9
Author: Peng Hao <flyingpenghao@gmail.com>

> KVM: arm64: vgic-v3: Check VCBPR in VMCR, not in the guest's operand
>
> Commit 4a03431b742b ("KVM: arm64: gic-v3: Switch vGIC-v3 to use
> generated ICH_VMCR_EL2") rewrote __vgic_v3_write_bpr1() and in the
> process introduced a bug by extracting the CBPR bit from the wrong
> variable. Just fix it.
>
> Fixes: 4a03431b742b ("KVM: arm64: gic-v3: Switch vGIC-v3 to use generated=
 ICH_VMCR_EL2")
> Cc: stable@vger.kernel.org
> Reviewed-by: Marc Zyngier <maz@kernel.org>
> Reviewed-by: Zenghui Yu <zenghui.yu@linux.dev>
> Signed-off-by: Peng Hao <flyingpeng@tencent.com>

[Severity: High]
As reported by Marc Zyngier on v1 [1], the Author address
(flyingpenghao@gmail.com) and Signed-off-by address
(flyingpeng@tencent.com) still do not match.

Marc Zyngier's Reviewed-by tag was conditional on fixing this mismatch,
so carrying it leaves that precondition unmet and triggers a
checkpatch.pl warning.  Adding a matching From: header or using the
same address for both would resolve this.

[1] https://lore.kernel.org/r/86wlp02oi9.wl-maz@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224030239.6528=
2-1-flyingpeng@tencent.com?part=3D1
