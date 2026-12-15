Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344444;
	b=BTB5jdNSsf9Te7jBqDTXKmX3BHLKDrdmqbDXeTzBb9uZtEFVq00Dky/ZX5FIEad89DcB
	 jK8Iv6gQ9gOAb08DHKf6Tq2Dv5M3n7pUQBTs4GI4VofCea6As13xl13lVRbjd+F9RyKVN
	 FV8UfxxH9r8FIIic9LkMJBdTa85f3nEFZVFdMXKDKWLeR8vmJHnp7ng+7YsblFDSHRnJh
	 DA2eKkQ90hzHUyio8RvEIxbuIRGXDU7h6B3PoUxXYzSZF+1ImZRIyLopx8q0njrY0tdcu
	 ottSDqv3Ss1h1qcd2fofZRUdxOrpp2zBnM6G5B2GIfn7j3k9iODRXmkLgs4hcLTZqHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JW6Hnr3h+bi0vkwRUGYsTb/eXOrKpwRZpU7ZrsfOrNQ=;
	b=ijitUkwU5SFL6HT7WylAS4FTmdYkJI6hv8Bjz+x9+iV09cqV3K/egylI+YgV/olKfMqB
	 jsGoti/APT0X8euUVcCXfNWG3A6muBEnh4O3vSpBbanwVe2nxGJTQ+UU9rZGOgiSPuWuK
	 NSJsdnvLSjxro9oj5E4Lwy0Qm8jAtMFOZMUPt8PnuA+bBZyFoMbg1dh4MHnKscd13cO7k
	 r15wIGAsqcKiyfBlrnmiJ7etm93jBxQj0gUsHfzu8+y6zFDlOMDuqNh7qaYIPG3KyYEP6
	 4eZt4pAE6IiemxMdPON4GwN+vM0rWmSN/UEtXyiyzbQ9s34hb1/qaayJRBQiLd9TRJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SCc2SYHw;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB013606A322
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 14:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB013606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SCc2SYHw
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so5610295e9.3
        for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 06:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797344442; x=1797949242; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JW6Hnr3h+bi0vkwRUGYsTb/eXOrKpwRZpU7ZrsfOrNQ=;
        b=SCc2SYHwKiFt8Xl/X+e+bIyTH1XrnZbpXguw9+TB9e8yN9X8YUuE3jsh1LZAaVX3w+
         liXeLrnZSE3+3ejv5rYsxRTYMx7FJzL7zptQqnmW+FL5Pktgm6sGQXRtGSUYG+cY1mKW
         qiK1aHKvNdp6D64jlZuu+2aj9R3Vb5iiTRra/NkhVO2NXyH9CGbqupzwVzmeGoE5R56c
         LnlQuIGUCad2hZ7FWLgqud9O3DfwrJPdq/kjorWrilr1zZPVaTbjtCLHZdlPEhXxyRcU
         9Tmt22FdbF/u2iUj9yTs+NBEaI4fjIurjmtcdGYsqeDYbQV3uguNMxDvapbnHwaCHZMe
         VcTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344442; x=1797949242;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JW6Hnr3h+bi0vkwRUGYsTb/eXOrKpwRZpU7ZrsfOrNQ=;
        b=Fc/9FfB+0mqMQ6d7qj38hTJGSoZBidfDCaZ4l9EOOHXaOfHcx9AWmLYBYF/sz1SAbH
         7U6MAIfOtrJOBmzh0cHtEscal12BIEFvFfAOzoFgcpE5o/02khzTQ1OSYlQD8dDy5od4
         ZGla6N1rEppczSqho/kSTzeTiNO9f5miXkDMdXNMsvo3ULFgMHVEqoEqDC5L1v9n7dNv
         okNIbSxj3D7c/G6KTSf4axyvp/H+76VL09krAKypGWXfN+CA1XPDc6W+vpIMw6sykb6h
         p4UeZPTkQa+FQ3dpw9YTsGVQZWN6oTPtawO/ZT83x78ubbfP2Esszhywi7Co5PRXxlH5
         wvQg==
X-Gm-Message-State: AB4q+uEoVCYHUnOwI/eiiNRXJ1vBDuo58FDBMvWgFY8WVnUVunPwvO9C
	aQdusb0BkXmuAVoHaHn7AO2wwttPmLxgOt/WgtAI4noI/2I1fNA95D73fxohGbRxrK0Fjozqja0
	BozoKedo=
X-Gm-Gg: AZFdTZef4gnY6ThaEB5OXcvKROoZhwNsJNxsWJp3gZrXKgXZxNt51M4gZbdD3kiseHU
	hf8GD0xN0+/ONCLDE/qb2o7B2cK2tCNGOXfuhtF6AyGOxJAK/ZE3OPJj1ufoYkVrAM6EWN/e7cj
	viPdc9V4IEdK1XHVozuxc6ApENQsQF+Vt1BSDmneRbwvwtS6n1nmDc0duG0Wsj6RezixdrIkSzB
	H4A1hcKt+9OPoFw6wTis9GQkATPrbGmfG+4MTtCxuHpKdtQZpwHPAVgNHNlWwSabj67V4L/a7+N
	qSyOKHUJk20tP2x9War0xRNMZd1XCEkzq5KxOZSXh4zN8Ji0mKLP/nBe5dF0cS7k2FnDKHEEeNO
	JkqXDnZ8GW/ikTuSMBhZsBDlLdDBJ09HRrF1LJlrHu+QHoVYYtm4i2MeYJG9aq/0ALl0EqXf5QC
	tlQaL9lxBGohSa+1mW3Tg99yv6nK0Yu8OhCzttVIIU7ZDwP86oSG/Juz1LYuI68IgSPUdg6RedT
	iQOYAC5aRWH4LLS6tgp9JJLEmgN1vKuq/qSizSIYqH5+vUGnhtvbc9HirVdyzUHBg92ICtIpOJO
	ER5C0KZ9TKdwXTeKJE9K7HFETnqMRog6SQTBMBoTOw==
X-Received: by 2002:a05:600c:1987:b0:4bd:8377:c249 with SMTP id 5b1f17b1804b1-4bd8377c3c6mr117859265e9.3.1797344441851;
        Tue, 15 Dec 2026 06:20:41 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm56818155e9.11.2026.12.15.06.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:20:41 -0800 (PST)
Date: Tue, 15 Dec 2026 17:20:37 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 1/2] KVM: arm64: nv: Make a shadow stage-2 fault retry
 after a stage-2 TLBI
Message-ID: <ayFMtRG7m8iAv48T@stanley.mountain>
References: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
 <20261215-s2-fill-race_send_v2-v1-1-0f8d4bef3e4d@pereq.eu>
 <sashiko-outbox-270569@kernel.org>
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
In-Reply-To: <sashiko-outbox-270569@kernel.org>

A lot of good points.  I'm not going to fix issue about the global
mmu_invalidate_seq counter, but the rest is valid...

regards,
dan carpenter

