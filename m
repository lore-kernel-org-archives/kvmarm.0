Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796570362;
	b=lLtuJypguybsz+65kTXkmo+2g2jrhYoJpk8TTED8lsG4R7aiYfje3YTkkKYhKrbSD5PP
	 G0AsYDxKpQvB3vqgSQJzShs3541cUs081i8q+EDF1H0U43SU8lVcBRMSI4ThUYj0/pa4S
	 Fs76APfQJgbMPxYE3nqyLuokQqO28HKzllcH4rypdxhHXoq+inAFaWzm7xAr8KB77xEil
	 skoid+PKVRXPgfBV/KgTGvQ5dN/Rl2HZYeIsdMQ9UeXX787yvKhl+I9oiWvWsYKblbf4B
	 a8xF6UE16u+xEv0wwa3HlppoXaPmDz0k+S6i1ySzYVfTq0mp/xHECXDnxTpyZ5ez67g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570362;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=VjeF4szM/Li9JmeKPubrepgLQQ1LzW+z0zcbJ1YhCzQ=;
	b=nX4I+T1MhIM+TCbaxm1VZgxywdgQEUdF82YInFcDN7e/CH1uSiV6J2nEsintwjMVs3PE
	 nVeSTRreQCMf+U8ZiAr8JUlK2CEonL6f6vVibKlRJht+r/KS655i2VlK381+TenlrUzQV
	 q0FtCrG4fUvd3G2439m91MnVjX27iGwL0+mVQ5Kcuw1631dVA95UnuLSLHIC/YL/Tb8XD
	 YS+qPNYzRA71jei/PixvD4Nf2IsWOC3fdw2wOToeZBEIKyxv8qUn4LWqfLF3ttB3C4YHV
	 Ahe4/7ksQO2jyMmtUBjAYcDTXyMsbP1A6LPW3/iuQjkX/FKEO/DWXoZ1yjvommHYlnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ws63rbPK;
	arc=none smtp.remote-ip=95.215.58.239
Received: from mta1.migadu.com (out-239.mta1.migadu.com [95.215.58.239])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0BB606A31F
	for <kvmarm@lists.linux.dev>; Sun,  6 Dec 2026 15:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ws63rbPK
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=VjeF4szM/Li9JmeKPubrepgLQQ1LzW+z0zcbJ1YhCzQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796570359; v=1; x=1797175159;
 b=ws63rbPK2nBjljuvcXhFTVuBtQEXkp4+FFcXBBZEAtxGQpCVQ30WuoWsPfwFpeb1vkDzGngs
 WOELbP1FkzKgoC/GrxqlA1aQLAaDLCJSzzpzCZv/ck/9HyvYe1vxtMaXL+Y2CsS3SLTBh7D3lpJ
 acm0AkCRFfVRhJvCQzE3tgt4=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ed1a1e87b3800362;
	Sun, 06 Dec 2026 15:19:19 +0000
X-Mizu-Trace-ID: ed1a1e87b3800362
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c35549daeaso6119e87.0
        for <kvmarm@lists.linux.dev>; Sun, 06 Dec 2026 07:19:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEU3NZ5Zr6TzLMR0PByaWhyOksMCloDkzKb/dzOCxoOBG8ZkwGAfaIZlmvX/R0HXuDGhPAPc8k=@lists.linux.dev
X-Gm-Message-State: AB4q+uEXZTDLuPcXPaTMZO7ErXjKKdYBqq6M6Hk/OLDdfuv/uvLo09RR
	xrQgZOHLRj7oBOsEANEprNWP6LLpXFS1f9pLlWrnE83CnnsWdGcz2gM8nbcsE1or/lywpXAhq8y
	l1kJR+ziblBPpkSrwfTEumC4iI5vwMU8CmvsSWmAg
X-Received: by 2002:ac2:51d0:0:b0:5c3:a01c:2da6 with SMTP id
 2adb3069b0e04-5c3a01c2f35mr56e87.22.1796570354739; Sun, 06 Dec 2026 07:19:14
 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204091225.775137-1-sesame_h@qq.com> <tencent_489D5738F7A00121BD68A81804E299C2C205@qq.com>
In-Reply-To: <tencent_489D5738F7A00121BD68A81804E299C2C205@qq.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Sun, 6 Dec 2026 15:18:00 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxr-8Pm=e5AC+kYWmbkNv==rFJMJJ6NhQeZ2FJQU9P+Xw@mail.gmail.com>
X-Gm-Features: Aa3M54qqyL5v2glmsUtrP512gOX88p7M2UK7dSrg1u9AeGQLHOH1EgGrpWoff9k
Message-ID: <CA+EHjTxr-8Pm=e5AC+kYWmbkNv==rFJMJJ6NhQeZ2FJQU9P+Xw@mail.gmail.com>
Subject: Re: [PATCH 2/2] KVM: arm64: Only clamp MTE_frac when the VM has MTE
To: Minhang Zhang <sesame_h@qq.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Cornelia Huck <cohuck@redhat.com>, Christoffer Dall <christoffer.dall@linaro.org>, 
	Dongjiu Geng <gengdongjiu@huawei.com>, James Morse <james.morse@arm.com>, 
	Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, Minhang Zhang <zhangminhang@kylinos.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Minhang,

On Fri, 04 Dec 2026 09:12:25 +0000, Minhang Zhang <sesame_h@qq.com> wrote:
[...]
> Use the MTE field from KVM's sanitised ID register, which includes both
> the VM's MTE capability and the nested virtualisation restrictions.
> Only apply the compatibility rewrite when that field reports MTE2,
> leaving MTE_frac at zero for VMs where KVM hides MTE.
>
> Fixes: fe21ff5d4b46 ("KVM: arm64: Make MTE_frac masking conditional on MTE capability")
> Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
> Cc: stable@vger.kernel.org

As you note in the cover, this doesn't depend on 1/2, so it doesn't
need to wait for a respin of that patch.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
