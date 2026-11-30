Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027422;
	b=y0+/GALWu31D7NmErvk2SHLzmV0yqQf4RjSQPD+GrwXyiGzUpMiynJw98BrkoPEDk0ps
	 LbDxZ1ymEsZDJBcNK/c0y3izrWPz4ck7+je67Ct0GWUSSwO0Nk3ULn2qDF2o9O9z46Eyo
	 2V7/RfU2GNmSS+xRRM96YUooHMKLh+n3xktCexZ78RVjoZ8n/3WI+A3nAe+n6GjJJ55/D
	 b4VA4oeCeLWzuuK0o3PHNt+GMkaodS2nvFM/GBQgxWk0taaaCLyhk29LaQX4GPU/zynxv
	 PPyHwfhhH76j378jB3/HUgXlaY5UqKi6eIVDWDbsX16WF18l2z1fl1Pr5X9xZSwICyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
	b=dlyqzHKZoV01Tijw9fGkPLggQcbO16/xC8PmUW5L7CoZ6Nogq5pdObqzhLvBQrwsUEv/
	 YygXQ5dRey/baBQp5V2cFcG1OwvHr803lISnNW9CYbBmNnjZ6St18jK+SI5n4UFg7yc3W
	 jynltXBuMZhfF1DjZtMYkQl06px+J5W0+1xjBjotO8yd/xRniECTWM84sq8s5q9DOwOaK
	 eBeVFB+ZVOCAod5nDjokcHzR9ccpo+byJrPGP6JmRxCERah+dMJWsDNJ2Thn528XXT/DN
	 ksOM0Nyvk4TBgnTtdnpGPsVxntV3JzbbcIU+KxFrx3LsBOOBS/2oVkGOs5Viz65rb9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=onEtiIcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8706E606A32F
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 08:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8706E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=onEtiIcL
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c35549daeaso3392e87.0
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 00:30:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796027421; cv=none;
        d=google.com; s=arc-20260327;
        b=mTA1O1PlLhCKc0sXvkO0SWPfeG32slCx7gF9AGxOlE5llgy4x1bYjnFOWJg1Uo1MaV
         6EN0ZnrkX1mH8YHaTIHcpAmP2p5N6UX0hHOK3fxajH14MZucEh63Car6mE51MukQ6x68
         kP0dCLMYvoZwR1ZTEBJPbOaF1RCHci+5UrDsk5iK1/WckTw4LCxNNf//toP8fsVcRUAZ
         YIsU6CCHNbjbZTqtdjYp94MVC7ATYFtX26w6ZB71ReB8/V3GhE1d7//fTc3USMI9h1Y2
         ELVZPjHPiTAxsqeEBJwRWYkWqwa8OIn3GMONuucpNRJCrXANsue8kSCXW8Wjdbyna91Q
         YElw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        fh=crQkefk78ECB8pretF08089gsZkjMz7iJK4tkQCbof0=;
        b=eojuUNVyXE+wxgrHbl+aOZMiviQMRthfrecxWcuwLyQ5M/XV0I1WHO3md3T/vvrBtN
         KIQ6rlid55jY6lMZH0AjwX+CdXABqqIN+gOjp5cozZ0yQN7s7MaTtFR9tCajoVMG4yHm
         veLrcjY9uWNsp0vA6EGiQmzBforUsndq9Ox8yabg5VscHyHRZ77V+dTa6XfxpscgsI8g
         9vCLMGK9IMCbKzhplVt7nkNJO7zAqHDVPu9CrpdwuBuNCqjO32eb+Oz3oohP1yh4MERw
         62pggfEe6jaKr3W3DAtfoXGWpk38utRF27bCiTxcVjkRfQt3nTQOwwEIZvrsKeomxyXz
         mkXw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796027421; x=1796632221; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        b=onEtiIcLsB/fhCq3YPMVQPokBUwKQ9sTM+0EHbh/u06Mz9kBKC00BF57GgMiyZ9vgt
         SA8gyItLiqWRrmcgml/K0bNWrvkr7/0y50ekU9AMB7Q7EO3SEOn6HbuHRByy6QJN7jkK
         9nyGrGo9xz+y6eRB5g7ZLLD4qlPSXQarUHFZ7oCkcjcPAc86+CVyxJxAtkEw6IbXGgIw
         rPQVUq41+F/ZccMosTw/+Z9pwfjHhooPHxaHq70LK+J+jOLYUU+uaAqDpUjZqeCanNkd
         EKmSoLfZh2WDiRnRrmgtkJYJA725cxF5UpmJ4Ge3l779EMu1cLXl0RA5VGkvQAdICypk
         gszA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027421; x=1796632221;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        b=BMdciScbsUbu5xf7VWcY6s6z3n+UUN6/mk0J0b/05Kzjlhy5jxGq4UjbCW93IS32wj
         CbC/QdqlsNKXGe0/FN27Wf7tLCQxSZFPXrWd9zXXu9fvkD8MbAwQKe3zY2b4hpePivmq
         uRUsOjlbhXViQLjexcFzXV4x03mxcmS9RrceWnTZ8nl6yG7glzqFQGoTs+yj/tG28o8f
         I6wFZVINkf3ed8m1JsgxQw+xk13n3VXk66VAkhMs/rShkv5HCS+0TK0JBbe/oO8wc5t9
         +DmqnIpEarSt/AAJfwL/U+0QxCbTwI++OBZzhNJE+BbviR5r+5w3Erf9fnG5rlQtK6g9
         SSYw==
X-Forwarded-Encrypted: i=1; AL+hErGH/QcXF5NKTQk+57zd7p1nl+10CJsLbOH6kzDjDbBX9Fu6mPoXpE4PAGyhKcBeDXLvbWcgYyo=@lists.linux.dev
X-Gm-Message-State: APuU4Z9svzpO0ZwytgWTVjql7ZKhEKTZX345gP9faYmmMFC6kTdVL7z9
	xEtUlJ0Jx1sLQThz4IGh62umEOlfW5DJNUacpO65mIkTAitqC7qrUqjTiA2PgRkvlEVwk0QmDNm
	NS2IeUcLQyriFZe+09NTR7A6mkpiJuUrI+O5q118F
X-Gm-Gg: AZFdTZfjkzcQ7EVP3/Y40O73d1dGjt4HN2vziuHJQ6nLXm+eFB2L5A0J1/uUEN5rmZF
	zxhhhsebJKLZrLwpS/2L7qVZOYltiyJq72g+NlHSp74kRDwUfglmp+iTV1pR+RFz5X3V2mntSPE
	YVy689fkhsAzM28KEQW8vy8KSang6+2VE1ww8YkcjaQUpMrrLfjnN2GEuWTk44L9GCwuRSE0xLP
	DIYWeVJrjYCp95PcIZp1UwIL1lDwMTXX8PgJUfvYO8pMLV3KZH7p+3nUlwxb72zjuPjtNN9y65S
	IswGplcISJynVmigJAK/erB1SnrCOTW5hZ8eykHpdVfJ0skZSK3xwmraFkNR3UcnhenvxmQOCbW
	ho011VGjIsiHhqi/gUl3RYsjLFxQxqNB74dju0wgWGTaW29mgokN9NkmamxGn8XwWfz+ZTrrn9Y
	8M4PSY66rGQ+L08r7r8EDLr94kYQ==
X-Received: by 2002:a05:6512:3d1d:b0:5bf:f0fb:2c9c with SMTP id
 2adb3069b0e04-5c1c8256cebmr1039039e87.5.1796027420241; Mon, 30 Nov 2026
 00:30:20 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-5-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-5-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 08:30:00 +0000
X-Gm-Features: Aa3M54qgi2JEjUd2nc1TLASUUWrcoAoW35U7grNbPn_a1ZlMi5eEGPGFwwZACFk
Message-ID: <CA+EHjTzuPrBL496buei0gNaKgX7AYsLpbQnxGUwR+c_08U8uBw@mail.gmail.com>
Subject: Re: [PATCH v4 04/11] KVM: arm64: Dispatch stage-2 destruction by VM flavor
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

Hi Steven,

On Mon, 23 Nov 2026 10:42:24 +0000, Steven Price <steven.price@arm.com> wrote:
> Select the stage-2 destruction functions through the VM's stage-2
> operations. This keeps the native and pKVM paths explicit and lets a
> Realm provide its own destruction callback when Realm stage-2
> operations are registered.
>
> The Realm callback will only free the root RTT pages, because RMI
> teardown destroys the non-root RTTs separately.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
