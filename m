Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368013;
	b=vIaInQwyx2BkYbF8zGuDcMdYZBmXQ8o9bZBNoHWFjujE3LsWRLH/inIwU7CoPXude6+k
	 YRWID9UpqIQ8AHv7XO0UaMPj16IaLYOPrl7wbWxx9MyooIFFPuT0kdUlapQ8e/U5dHcp0
	 alpp3ZcsygVW3VmK9FfSpRx3ZInuDt8tRQctqM/ggw/4O5CP6OrKcHeZNeZNg9GjYAEmV
	 isAa6CgLqhg9PfJKV49WSKoQsd29jmfgq+MuuVcxXERBuTRLJBFabx7IlPWNOdyF+VjAa
	 fY2dH55FiclfD4nekJAHxN7POFP5bP/UeoWXiAtpeQT1KkjYRu45iSgVmg74DCwpg/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tgAb5TtrXRric0zDTb8bAWNJtTXE6HNlJURTZ6cvdUQ=;
	b=OQogLdpl5Jq1g/JP8J6NFx2HmOvKxK5JlHaTWRfHhoz3SaQf7NVN8To5uZqY7l/afhaI
	 VgNCmrLnF4ykGWXRpnOhygEZgN1cPwN1Qz6YpwT20vsrbNODJhhd99E6vPTkWnUi6hmN2
	 xmR4sm/1fkEzP301FRRpJ0gs1S2dmI79WtuQeAaNI14Gc8ZTxA4hsSJKH5Gsw9utzJQVe
	 xs0tbk1Y0ZpopmypxXl1y+FZuSiuLiQJoHQ31u17+RgO7VaF4bJHgldGAJXQdScRhEHBm
	 XdhQhXZVNzWfl/6Wo9dr2u7SD208JHybcYtsFp214b6D3DEry5DGZM+CHBmtXpfcWlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AdTbAlfV;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD14606A682
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 20:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD14606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AdTbAlfV
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ae9b6983eso1639537eaf.1
        for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 12:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797368012; x=1797972812; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tgAb5TtrXRric0zDTb8bAWNJtTXE6HNlJURTZ6cvdUQ=;
        b=AdTbAlfVaSY/lfH+O7s6M4ZbicIv1uSQxiC6gjeArVzw5n8aH5ADScoIFYgKqVOtHB
         dNyLhE0iJ5fu8a/3kuFhWOZfxK79NNEWHWW9vMThEZ2weQs+viIg8/g3IABycjao4BOO
         4OpHoz23zT1ZSrKyi0LD4d1Q+lOuOE2FytNGXsmY6j6/5DZttaz55WPAK+Mf5c08ZFDc
         Obyfpkhhx39m/s+uyjAr4sIXTr0Jhxecd4FhIE3gZyu1VMQZzjWdMTw0Okrk880KlO0t
         ehnMf0+uIuPRrvDXhvN0xVMI5GJhkCQ3fkYoYeeSgnRf7mWieFKgSR60yWJ9HAp4IvT/
         1xMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368012; x=1797972812;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tgAb5TtrXRric0zDTb8bAWNJtTXE6HNlJURTZ6cvdUQ=;
        b=ltEVLKn4TWsXzPguimbHuxNKxYocO3lc1VVl2i8KQfp7aGNAPhcJuyjRnuyWkvTFJA
         N/OO8RBYNF36xyz8iFS/AxaLet/6Y8OHMA7Dkv71c0MB1Oa+SFpcmvuyEfF1cBDTwkp8
         EXgrOmVm4keU8ziFPKAp1D5V88pZFBGvFRJLuePy/B8Zy6irBmqak7l/zf6MaLp/isEk
         imXlHDSKExnYtUM2XWeecE+Cmttcn7In07RjZLTrp0cCBqiQ53urOBjWNWhjvXegab1E
         NuP2WC0FjlhEzFIKjz9pIyM8I4yvPAjOFX8FlBWq7TX3OFm+mp0eU/IEMj5El56bQ6wX
         yRUA==
X-Forwarded-Encrypted: i=1; AL+hErHIPMlP+WdpbUGC74nstxgVQX1tJvE3vvoOR8zZ6wHlazkHk98qjQEB8Rk2B1zO9RfEfpuJfnk=@lists.linux.dev
X-Gm-Message-State: AB4q+uEnvTGNss2YLUYPOmveMmBcoCERSgeN20FyWAmtxsQIEwMNGLev
	MW1Lf9xr61Ll6yNF9D43MRPhtonQbDeC2Ih1FSPkqlN+uSjFiIeR9amchXindnmp9X/6/Y18MOw
	HqzcJkfK+W0i/cwHBjXYWBfwfbw==
X-Received: from iomg8.prod.google.com ([2002:a6b:7608:0:b0:9c7:a54b:cec3])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:338f:20b0:71b:bfbf:c524 with SMTP id 006d021491bc7-71f690b993cmr290193eaf.59.1797368011917;
 Tue, 15 Dec 2026 12:53:31 -0800 (PST)
Date: Tue, 15 Dec 2026 20:53:31 +0000
In-Reply-To: <86bj6nueww.wl-maz@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
 <20261208230353.1005512-3-coltonlewis@google.com> <sashiko-outbox-257655@kernel.org>
 <o4p7kck3ikkkkjvaddysv4722wpizf2ehnylz7dsgyz6b6vco7@cumxvvedapgv>
 <20261209235357.2232994-1-coltonlewis@google.com> <86bj6nueww.wl-maz@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215205331.2438450-1-coltonlewis@google.com>
Subject: Re: [PATCH v4 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2
 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	kvm@vger.kernel.org, sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Marc Zyngier <maz@kernel.org> writes:

> 3 appears to be the least wrong option, as it doesn't result in a
> DoS. You can always account for the memory allocated to the reverse
> map and nuke the whole MMU if it becomes too big (for some definition
> of big).

Thanks. In that case you can merge only patch 1.
