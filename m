Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898093;
	b=kuV62Zd8qjr5iCiPP/iSajgLgul8kgePT/+vGNmQewWyb0d6jJw+EXs3mMORjP99gaeP
	 f+MVyuqxlC2N0jsIs94ZkbAzDJZUx4h0RpYAkfHbITjtXlDuTp8DU2CvIvBWtN0rFSnyA
	 SgpfqqXzdgAo5ZG8EmSY2m0LONI07rQIf4wNCx4ilWoXMg5hbTMlZWnORmaCKA3j7x35G
	 rtAU0Inlqm27udbtlYNxE6Z5N1RbkkhMayvhVTIHL/RDQ0kgRC2YoBPQP5i/sJDnJOIhA
	 Sf46egX1gtO4NOfBehyPIV/yovpka5mhCCXSHpl36ddDU1R549ZLJmZZKTm3gt0vFNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898093;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3ZIxc/IAoa7Zubru1HmPBCrnsDtXoHR3Sf5ZCgcCE58=;
	b=rg4owfI2JPFjpoVDlVxC3RSolifY/Q6ejKzLk4HEZNcrUBWiSvqcW6+7FxpH2ds+A/9e
	 bYWLtIj5+Dj6ZuPKi99zpYgr+sUL39KaPItwjeiuMNTSh1y0aImK53gq5XJMYV2W4ZWR9
	 OZn1ihdgZuMy1hApZX9ywxrjHqPNBUEoJKhdlEfbHfjslXxRni99OBMr+KLktOge0GNk8
	 8esuiW3HBLwGqC3Zf8yzLsGeNU+Gw74Ctst/BPIuiKdkAOooaEuEl0Ah7MfZag1o5fked
	 77EzgIA1RGl3FGgpcvjvQG9mWGKD29pHSDu7LJFiGmnlzUVYsMhsk5sMzovGemTQ7qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="KA0Fn/Pr";
	arc=none smtp.remote-ip=91.218.175.111
Received: from mta0.migadu.com (out-111.mta0.migadu.com [91.218.175.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF18A606A31A
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 10:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF18A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KA0Fn/Pr
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=3ZIxc/IAoa7Zubru1HmPBCrnsDtXoHR3Sf5ZCgcCE58=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796898090; v=1; x=1797502890;
 b=KA0Fn/PrMYXn5ZrTkzSyY6qul//5Pmgsma12V3UTc+w1O9ubm0BYTm1/Z1jPziWHnEX9L5P7
 Jwsqth6buX9BeldFkPCozKz67VKL+1C8aq2/aRWWhTQXqu9fT8fHeYKKPr4/blvv5J0o4wkWe0J
 nj+v4gakrPJbNvAWHs3d79No=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id dfcf851830d9b559;
	Thu, 10 Dec 2026 10:21:30 +0000
X-Mizu-Trace-ID: dfcf851830d9b559
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c390766295so3704e87.1
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 02:21:30 -0800 (PST)
X-Gm-Message-State: AB4q+uHd9jP4Nru8BD3glQl4aZyF3yRww8VzcGOx3BjZ+kocwxORPJ9g
	/LJCGk/wPr1M0KB+9Kxln9VEzQOvdYzCUPNKGBE+gaLazeKIG6DO/XmwVSAXJStM1qvtPwrg2Pf
	9XZIqRUwUe2MBoJoz75vTLFlJttt63ekrE2Sn+AZM
X-Received: by 2002:ac2:4e07:0:b0:5c3:a525:759 with SMTP id
 2adb3069b0e04-5c4f393a438mr62428e87.31.1796898089333; Thu, 10 Dec 2026
 02:21:29 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-11-fuad.tabba@linux.dev> <sashiko-outbox-260572@kernel.org>
In-Reply-To: <sashiko-outbox-260572@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:20:53 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwLsz-ibH_mvKpYV=PTM=Wems2QDv7XvVg_26eMfXg1wQ@mail.gmail.com>
X-Gm-Features: Aa3M54og23g1_dqrAs1bqbg78-dk3w6sUvbVG_eMS2sfyriwMTzIKsWSLZ2iDU4
Message-ID: <CA+EHjTwLsz-ibH_mvKpYV=PTM=Wems2QDv7XvVg_26eMfXg1wQ@mail.gmail.com>
Subject: Re: [PATCH v3 10/18] KVM: arm64: selftests: Add pkvm_smccc hypercall test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:48, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Medium]
> Should this inline asm clobber x1-x3 (or x1-x7, like __smccc_call())?

Right, a serviced SMC would clobber x1-x3.

Cheers,
/fuad
