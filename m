Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291352;
	b=EKMxRxbEmnqCkOR0qckk/mIouyk1lXbOd4TYELub/AtVETaaziF3NNJDHwlPWIV2eIbb
	 xAyJuDMMSl0r0dbJS1KC0HU8A64huP6nP3GnqEt/jrPvTRY/xzsVzAP1AHnGKOx3EKbaV
	 ly48vrTvGRlbfbH/Q0A3OdeWfpKz8sQld9ITru+YctKCtzEziXg4Iavrz8RE9fW3px45o
	 dlYvDxBEhCuflaAsY+2GVmi/Bn6xI2yB9GqmSlxuwlRvl4H+HHP7vEX7SsG7GzbknIgme
	 J/wYdXFVNuqqGAxD+9fGb2qHUC6EMB3TZ8tAIp/RBNJNWaiWLY9u5txe/ye9yiyjhSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291352;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u490cTr5Id65plRkz5xZWMe78dJ5ZXYDrJsQXdTDzAU=;
	b=L7htE5S+bvxczpU+m6Oq4i4UZkOd7Zx50CqocRVmgcJTSe53lyPimsuLwF6iJhbaINnl
	 7O3+8oqUse+S6rpcpCCxfZyL7iPX8BwaE1rym7605bcFnpLNZcmCVp67mbPVnYITc+AAH
	 NzYLmOzwXcjLppUHqOr6Sl7pr4cUSdbu58H6e355RXYn9zosjlaO5wUvNqttE2WRvhgTb
	 6Qs1MBOlULrsUwpfpQqXqnDWhz+uox+6/7XmAFBVR2mZl6uJCc8IFIg6JgniJxluUSVXp
	 xyBazyjf9u0tguLaDIzzRRIgJEkDkP+YVjMXwSHt/sBlBVyVmPF/je2Zj+9/lWwKuNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v7XhRmLB;
	arc=none smtp.remote-ip=91.218.175.42
Received: from mta0.migadu.com (out-42.mta0.migadu.com [91.218.175.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19316606A685
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 09:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19316606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v7XhRmLB
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=uf/POZZBhIX3YAvmRCVmfYQXq98lDHaBD+H96Kcgcnc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796291350; v=1; x=1796896150;
 b=v7XhRmLBywEB++PAy2i45kmQftf8olFU0n8QNFf+UAone4ajaVts4I14vfuKQjZhbD7CLg6R
 K2iUh7mQK4gR6yjJv4/IdczVh+mXJhkCDa2c/ken3FQCj/7MoaV8RioW0HYlCkik55cluX4myvX
 dUgfBns8gCeEczIFLPtS1NSY=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b50b207df6d13058;
	Thu, 03 Dec 2026 09:49:09 +0000
X-Mizu-Trace-ID: b50b207df6d13058
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] KVM: arm64: Honour the requested IPA size under pKVM
Date: Thu,  3 Dec 2026 09:49:07 +0000
Message-ID: <20261203094907.3727339-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <axCCwQqUs0TEN7MS@google.com>
References: <20261105075606.367005-1-fuad.tabba@linux.dev> <20261105075606.367005-4-fuad.tabba@linux.dev> <axCCwQqUs0TEN7MS@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Vincent,

On Wed, 02 Dec 2026 20:42:41 +0000, Vincent Donnefort <vdonnefort@google.com> wrote:
[...]
> > diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
[...]
> > @@ -30,6 +30,8 @@ unsigned long __icache_flags;
> >  /* Used by kvm_get_vttbr(). */
> >  unsigned int kvm_arm_vmid_bits;
> >
> > +u32 kvm_ipa_limit;
>
> Nit: I think we have __ro_after_init in the hypervisor.

Will do.

[...]
> Reviewed-by: Vincent Donnefort <vdonnefort@google.com>

Thanks!

Cheers,
/fuad
