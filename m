Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796568141;
	b=D+fEV2gfna6L18GY3tQaXQ0LlJzN5dpVGR4ntCyLRzl+tiPYtGZ09ce/oi1omVzUQ/7R
	 1+CZhJdGhgw/Y4NZ5M73Xm7l1jZtcK4siaKYmIKZoyv1tIPSCu+G0c3gM5YmJA+qIPPrC
	 21laNbkhfxayP8TgFmBkVHX3iKiiYCOuJQv/E6X1pDSP/3PkSZJmIZCBobpfk0yd8dhn5
	 hX+vHMh53oTUkhXtN1jEwPF6tSOeAho9E4tlQJmOKCqrZrzHzzSJ9wMRp7JriD0CiZRQU
	 7H02S1o6qCfvyjZyPkYJ+j3GNKiy73UOp9wtzKpqJ9d7nuqRERqNR9Hzk00GkrHywLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796568141;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=jSnd4SKjfpiAufpNi2F9PswTY068UpBY1DA8Fs0AZuw=;
	b=PVgyoNkTVgH3yWisVLkSTxg5XcN/dwxpcHlOElYksLL+PrxQKq4kR5VeGl9VMANDf2AZ
	 EQDiPBE+FZfbUG/2mICJcdwieCLxuoMk+KvaDaomidnJhzkQRfIR6Ow/floPV7tmaydQO
	 SRWKDY70X00v5KoTB2fhnl9s3ePMVf4/eKrNu6hbEyCgprxFMwA7GL2l9zSRfoqJvimM+
	 nyeT8Q41qN+SwNFY3VfM+LDaQ0ltnyKwnjh4J4YWBRLOVYgA6C83BUJH0O2LPVqeR2yJ4
	 bmk294Bu8nFGt8rAzjBaj821sW6q01GFj08Jrce+mU87OFgLRjpCbJbWvn0nKLZkykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oHALiAL6;
	arc=none smtp.remote-ip=95.215.58.236
Received: from mta1.migadu.com (out-236.mta1.migadu.com [95.215.58.236])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD31A606A31F
	for <kvmarm@lists.linux.dev>; Sun,  6 Dec 2026 14:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD31A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oHALiAL6
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=jSnd4SKjfpiAufpNi2F9PswTY068UpBY1DA8Fs0AZuw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796568138; v=1; x=1797172938;
 b=oHALiAL6GzrYTq0rOOIK8qN7SVN7ysiY1sblFdRN5kQVMJqIo8zlvgZkDAsE6NUScMruh24H
 sCxDy1i3HXcqTKut4QQqZFsBWO7vuVMu6TYOciSUW5qd0+XUOkBS/j5j1Jc6CD6bMcAHa9XiWwH
 9YtYU7kLs13mMRQkmmmGwVwM=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id a4dd3f9409deb3f9;
	Sun, 06 Dec 2026 14:42:17 +0000
X-Mizu-Trace-ID: a4dd3f9409deb3f9
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso7604e87.0
        for <kvmarm@lists.linux.dev>; Sun, 06 Dec 2026 06:42:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGr2BV7CIz4o2PTVRpi+EgP+mmPMm5P2NRd6DSDUjzOXd5ehOQQ/H4rUBhkFkMrytfvBRV/ktg=@lists.linux.dev
X-Gm-Message-State: AB4q+uHaUfiQoKA5KlFPRWZf8+H8HYQPHF+qGRP17rSrZBKvmI7PAFkl
	Ed28BBUiqNZi7ZiL/QCCuTrt4PsAzySqKiFxH8TcWciPTHEs7RbVeVQd/oPHmQ+InPR1Xum/0E0
	362dcIOgeS0yBvttP/b25Op0RNt4Ss/K8W5B+zFb0
X-Received: by 2002:a05:6512:15a2:b0:5c3:9e8a:9619 with SMTP id
 2adb3069b0e04-5c39e8a9918mr4489e87.33.1796568131038; Sun, 06 Dec 2026
 06:42:11 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204091225.775137-1-sesame_h@qq.com> <tencent_D220D7CF2E1652BC42B9CA0D60E9DD43C908@qq.com>
In-Reply-To: <tencent_D220D7CF2E1652BC42B9CA0D60E9DD43C908@qq.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Sun, 6 Dec 2026 14:41:34 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
X-Gm-Features: Aa3M54qVv2_ww_UW3VkmlDf3fq40yZSaUk94TdV3EjMyRenu7exDcO1CobNwEDc
Message-ID: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
Subject: Re: [PATCH 1/2] KVM: arm64: Trap RAS error records whenever the host
 has RAS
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

On Fri, 04 Dec 2026 09:12:24 +0000, Minhang Zhang <sesame_h@qq.com> wrote:
[...]
> That capability is only registered when CONFIG_ARM64_RAS_EXTN is enabled.
> On a RAS-capable host built without this option, accesses can reach the
> physical error record registers instead of KVM's emulation.

Can you please fix the VDISR_EL2 save and restore as well, in a separate
patch? It's also keyed on ARM64_HAS_RAS_EXTN. With HCR_EL2.AMO set,
guest accesses to DISR_EL1 are redirected to VDISR_EL2, so a vCPU can
read what a vCPU of another VM wrote.

Cheers,
/fuad
