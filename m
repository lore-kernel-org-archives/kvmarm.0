Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331897;
	b=fLmG79Cyeq47nQh26+80h1dOLiZqpdtayYrBzWIDc9jBB1Rrk4cjyEHMlxdOM8/joYxQ
	 y8EChldbMpjpnepmKr1NiBD8hkUeYRcRRL3jJiDt+jeiK/vpwpx4BTYA8cwrr8GfEde3/
	 ovJD2asfi3aKXwWEwz5FCxo2039dI9qvtkQ6kICkMskZkBaY3MslPO+x8YdfxPY+n2DvK
	 mECm6mb4TwbzMw/3VAsOM/aibem4E+W6URs+S2hPsulERMthmvbq1pkEcpCCnMLwedyCa
	 D5KabQ/J1A5jVCOfCXAhp+2C/07IB1LC5jM7TucWMEJUfU4H2dpXz8iKuM7cpTCRK7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331897;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uPxHwgJAdRdtpXVZCmD9PxcS7E+dUTv+WGao82J8ecM=;
	b=aZSVdZhq0x6SQubLLD8nrfcJlRoyLmCntorjf5cYuMKLUw3rRn6IrgHDblMrWKLl76lW
	 Qz++Q+UPhZs1ScJ/q4QmhFJSVjKOeUnLP/ZW9D96YMdX7T/6hIUXgPfYdhkwJbTkHY0BU
	 kd2JL+lcJE9IEOR7fmcSKIZnPYa0TqZ/dqi3CCqIlUtnxTyAFrtROmkhMBIJEofZqmXk+
	 Vinv9G6tB1J286KUc00Vwqw60dI5oV7QgUd7f5WU2OA5gYuijQaGPAMhT6QyICdSpDFsX
	 QEDtrpaPPP+WfR6Ssgi8q6a+DmRkP6jdg8LjCFbCcVGasg5fOy4Jir+QbFQV6CH7gLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YB9/x5b3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2039606A31D;
	Tue, 15 Dec 2026 10:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YB9/x5b3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2821D1F00936;
	Tue, 15 Dec 2026 10:51:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331897;
	bh=uPxHwgJAdRdtpXVZCmD9PxcS7E+dUTv+WGao82J8ecM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YB9/x5b3CsU5jj7+m8sYOqB9fr1pa6dq5kiwM76otqtjc8z9ZJXwSy/WfDJJ/naqu
	 Ov3sOaFVL7ASAveHVD6BUn66BHOAC2NEVacHSw7Qy4nxIF3NYkaix2Fi7mnt0DYILf
	 q7IHmtMLSJUebBCRXUv9W/TnlYlmNsFXRxK242L5gwacRBOPs2gDIjEmGSvseGiH8k
	 kW4yuBzdxBaPhfnlVH/Gv4YqoSeAc6z3slZ4DzAiXHOuZ/cjI4TllHvJWzWolX1m/6
	 yHc2j8na36x1ga2ztnVRQQzt5utVMwrV0q57pE2SO4zzl7A6IWJJ/OInFMr77pNjKX
	 FcD3841066glg==
Date: Tue, 15 Dec 2026 10:51:31 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Christoffer Dall <christoffer.dall@linaro.org>, 
	Jintack Lim <jintack.lim@linaro.org>, Leonardo Bras <leo.bras@arm.com>, 
	Wei-Lin Chang <weilin.chang@arm.com>, Yanan Wang <wangyanan55@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Usama Arif <usama.arif@linux.dev>, stable@vger.kernel.org
Subject: Re: [PATCH v2] KVM: arm64: Unconditionally top up the mmu memcache
 on user fault
Message-ID: <ayEbpjGg9z3zkXf1@gremlin>
References: <20261203-fix-nv-cache-topup-v2-1-afc8fc1f87a2@kernel.org>
 <ax_5V6wh9zQuTesm@gremlin>
 <875wwvobud.wl-maz@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <875wwvobud.wl-maz@kernel.org>

On Mon, Dec 14, 2026 at 08:18:18PM +0000, Marc Zyngier wrote:
> On Mon, 14 Dec 2026 14:39:11 +0000,
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
> >
> > A gentle ping on this one! :)
> >
> > There's an existing bug fixed here (and no measurable cost), and Usama's
> > patch [0] relies on this (it happens to make the bug that this fixes far
> > easier to hit).
>
> Please see [1], and specially the last paragraph. I mean every single
> word of it.

Ack, OK will resend in NY.

>
> 	M.
>
> [1] https://lore.kernel.org/r/20261211135514.2777344-1-maz@kernel.org
>
> --
> Jazz isn't dead. It just smells funny.

--
Cheers, Lorenzo
