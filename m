Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931634;
	b=Ndedu6MKDKFdzYB1Q4w4rtLibsg1mzvmc2HayUUdjCuvg9dXLZNYITsyaTd73RBOlmFr
	 /MKTfIB/Hf3is0T9OpVbB3FuVGwPq+wDMNHBSuvsmOqDv6hGF0KrV6Y+wLsZKxxNXCCv/
	 xc7zU+hawujodHcqhpib6skvQHyZDQsa8iA2EKBKGpt1OpOmLC8sDGeFk1cWZ1bwD518a
	 8LTPwz/XW8jr+57WgTO7nKoTOmb1FS+b4M4oWVWi29vvBefm167E+xASooVXDlkawW6dV
	 hyu+4DAZ8DFIRm9GsKqOCSZe4H/3SANCW5dVZ18kQ/r9gecPQy0YIkkLCM8x3rk7jbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931634;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=tt3qv9CazPLNVJeOxc/+shwgEbtpTK0tKHJ9xc3/R3o=;
	b=eiONVYUQNEvLOEAs13K70AKIn/EEPxXHG1nnlnEGHm8Hnuyhfb84SEeLWa9nJz7HgVo/
	 pqUMSWXLMs5Q6JDF2Cak2i3HaHvk6/0uFb7qM0nmyToJdV78oRecGVfYp0BsV1GmTT9KL
	 ASiD+jXOSr3VzDjcbfFYD/G2BQOnmJdIixx4zv0pld1YKR+omR6mD75pKiHpjV9HCTbH9
	 G4BIxQd03T4iTjiqwTYF93ZKY55n5v0yFoWXOOVQHOoskqq6p42jk4fNpgLhqGgwlTMxu
	 sQBD/X3FtOyUQnRUsoq/fJiRU1Lpf9QWLPBfX0muEy3EADpCN6jMMcmyKX2WUtH1ABw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jiq1iUko;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C75606A32F;
	Thu, 10 Dec 2026 19:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jiq1iUko
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7AD41F00936;
	Thu, 10 Dec 2026 19:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931634;
	bh=tt3qv9CazPLNVJeOxc/+shwgEbtpTK0tKHJ9xc3/R3o=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Jiq1iUkoD/bHEXsmGX5O1fPLUlRGFbISqIUY1Jr5L2qI+42ury1ZwX5rQXnrJ11Z2
	 4PvvGg2t/SMRneh46qexKYBDGWBClQAcz68JFUgaSG0IFDgo4OK1E+96rIcjkFU3y+
	 Bj780g06C8mr7hmG8AH1RJn4i5myE0WB3MUlwBG0C5bsDgq6z6tUSIrCykVm2+6AV8
	 EwSPXbgkI4I7WXXfnqyD/uenuXW+CRVvaJOxeak9MUEvi+fGks9ylqHi7TsXftsB+E
	 7VPd3HOGU+Ky9OmB7gSufg0nTJcVHLDYXj7Tkbf7aADhSjztqiEiq4AmqG7ipuCEHe
	 5gX8lTjuI7y1A==
From: Thomas Gleixner <tglx@kernel.org>
To: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Zenghui Yu <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org, radu@rendec.net,
 sascha.bischoff@arm.com, oupton@kernel.org, fuad.tabba@linux.dev,
 joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com,
 wangzhigang17@huawei.com
Subject: Re: [PATCH v3 2/2] irqchip/gic-v5: Replace the dead linear IST ID
 cap with a build-time check
In-Reply-To: <86y09xv4sx.wl-maz@kernel.org>
References: <20261208130904.643-1-yuzenghui@huawei.com>
 <20261208130904.643-3-yuzenghui@huawei.com> <axk42VnJmO_C7KY4@red-moon>
 <7a9e2b7a-9539-29be-7d51-41f0431b613f@huawei.com>
 <axptcp8LWUyysHLs@red-moon> <86y09xv4sx.wl-maz@kernel.org>
Date: Thu, 10 Dec 2026 20:40:31 +0100
Message-ID: <87qzfohqkw.ffs@fw13>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, Dec 10 2026 at 09:54, Marc Zyngier wrote:
>
> I really wish we'd stop bickering about this sort of stuff and get
> this patch merged instead.

Once I get a final version + reviewed-by's :)
