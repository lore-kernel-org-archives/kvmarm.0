Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447347;
	b=fhqWSLlmcYomYlKIV8G89v3b1IhLK+r1ILck+NcAuhF+IzcxuIX1EqstQ4P7UCC98UVT
	 GLBO+XUYnyfhfvjBBcwv7T1d5+2dP2CAuSqUtAxZEcZh6+523ft3oZNRVybChzoYhpIgv
	 VHO2lsEI86oiwvKhV8r24IxnwLR+WnYzqMfg5f4OwnGZww4tYQHFhBiIDKzmPMdoKDR6m
	 P++WKAj/grZk/Sb1aDeHhOrii4aWZ+a0AW2ntoZqYb2j7rv9Zf3sC5yJLPLR0EmVojLzs
	 Nmq+QhjcuwhrsnKv3KmcxexGKWbZ34VAwG5DOnBAVuhLjR191BX+228y40M2vteHDPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9yqz8wfTUPR7k4iothgNob5TQLByX5ZhmAJmd+zrVSo=;
	b=nsjN2pXHR+KZGnCL99LlHyHxWAiUYKrFWtRNyqeM12ZFclo6BDXlfGJx+zNoihGKjGXW
	 Sbtu1znphofzshMCbh/e8Pj6i1SVH/30XwgKEltBulSG/EfJqNQwVF7IWQnoOQqNQ4E3k
	 mBMxWVkCh2DaosgXIcMAsQrUBLDps1nJYpakd4VDghOx4OCL1WZHPk137o7GFvC/fLPn6
	 8Tp4x4AhA5LL1PMQSGtnnVyhuA3Ou0tlq8vVmXW59w2/kxY0wPU4qGezPx82BZhFJxUav
	 UscwTr67MJhNzAmS5al+bdT0FpZz+hZiWZGV+DA1ZDpBT7xZyQ6XaPsLoQfjwe0HP3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TE2z0yPO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19544606A32E;
	Wed, 16 Dec 2026 18:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TE2z0yPO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 714FB1F0156D;
	Wed, 16 Dec 2026 18:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447346;
	bh=9yqz8wfTUPR7k4iothgNob5TQLByX5ZhmAJmd+zrVSo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TE2z0yPOyvi8VksxNvNO9k9q1jCH9hyh6H1OoLc6HJ+H4bs/tkTAczSdvvUNn0TFO
	 4l8G4YzNItrOUbcI1xNw1ZCtQEdSgIK9VLDB+jPleweW3wAWzZ30oxl8U6H2Q+F4lZ
	 jJibr3pYjqiL52Cdx2NG54g1sdpgzLPx4Z7ENWQOXOOvO1jP3ifkrlbkzdZl3N3S9a
	 A3c+GCwe4QctAuuvp5O5IJM3aCK8Cj6NCtmp2Xg1KhBSgnNeyv/F+AiFRkFOuE8wkk
	 +njjBDDU5z/jMFY1tF8X2KBz+8SuJXnsSIDHKHNrq7JZxcWxOKMXYXOO+WFU3UcLx4
	 QPS17OBMdLIgA==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Cornelia Huck <cohuck@redhat.com>,
	Minhang Zhang <sesame_h@qq.com>
Cc: Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	stable@vger.kernel.org,
	Minhang Zhang <zhangminhang@kylinos.cn>
Subject: Re: [PATCH v5 0/3] KVM: arm64: Require RAS support and fix guest RAS/MTE state
Date: Wed, 16 Dec 2026 10:55:37 -0800
Message-ID: <179744729929.1095271.17876294716069263411.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214-kvmarm-resend-v2-20261208-v5-0-1c651d25174b@qq.com>
References: <20261214-kvmarm-resend-v2-20261208-v5-0-1c651d25174b@qq.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026 17:22:35 +0800, Minhang Zhang wrote:
> This series makes KVM select ARM64_RAS_EXTN, clears the guest's view
> of DISR_EL1 when RAS is hidden, and fixes ID_AA64PFR1_EL1 restore for
> VMs without MTE on hosts that lack asynchronous tag check faults.
> 
> Changes since v4
> - Patch 1 adds a Fixes tag for the commit that gated the TEA and TERR
>   traps on ARM64_HAS_RAS_EXTN and links to the original report. Marc's
>   code and description are unchanged.
> - Patch 2 follows Marc's suggestion to skip VDISR_EL2 accesses for the
>   nVHE host and simplify the nested vSError checks. The Fixes tag now
>   points to 18fbc24707db, which introduced the state selection logic.
> - Patch 3 is unchanged apart from the Tested-by tag.
> - v4: https://lore.kernel.org/r/20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com
> 
> [...]

Applied to next, thanks!

[1/3] KVM: arm64: Mandate CONFIG_ARM64_RAS_EXTN for KVM support
      https://git.kernel.org/kvmarm/kvmarm/c/d990c43d3911
[2/3] KVM: arm64: Clear the guest's view of DISR_EL1 when RAS is hidden
      https://git.kernel.org/kvmarm/kvmarm/c/b0f4f35a0152
[3/3] KVM: arm64: Only clamp MTE_frac when the VM has MTE
      https://git.kernel.org/kvmarm/kvmarm/c/8b3cb3da8c08

--
Best,
Oliver
