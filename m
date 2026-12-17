Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517430;
	b=iYlJT2SeqvDgElyBZs5/fo5pMdUUAvwM2JpG8st1wb8j5HBbGGqYaN+2VYSp3Ts8CZ9w
	 Mt4vo2jTSHEpJOopmyO+3nZO2kzG2Kxk+x5U7ssnHM0gZGu8r3m6JMFJB3VpQYw4/TKcI
	 r+wHTmf3cdMvtr2fHcd6SK9HOlIT5dSq+e9cQBJnGUyZJAew/7Xr6C/8oQ8e1FAnpPOjr
	 2fgyb/IJL1bGHP6bIaRWbhUdR5ajoQ/YHzBOeEcGgO+87nVG7DbB0tXqN7XYdTxH5iwwM
	 IRursHa92eFYRKOirm7PEb7bXCWvOqYhOcf21IfsvIFj/gZSpwxma1/8hyAxK4SodzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8FgxOUtUbPLH0XEkpZSaZh2w9GujgKzCsoXbmGv8MmI=;
	b=lcMtgehM+kwA2yQKeSlsVn3LAZm3KCjHx2FPFbcTtpJYTYPTS+6zzSU5K6SsLr/h0LwZ
	 /Sl8Rutu3tas09H7rJJ9theTdDGpF4rl1DJo7WqO8cHKNFDhCWI/teK61DMhR4czhp6ef
	 BYdpSJi8tn42eqllatdNq0rYefw21eNw1daSzIMlltKj95MRzZ5u02FtSGaLaIhXn3egA
	 gqxepdUzhhT0MP+tKVh6GpIgkZeT1G528yYtx8hZ9//Qczkkpgk1GAR8WB5tkYQ0vfArb
	 nFzQKdeHjVFBAyM0MqS/AiGagbkLxAFy0oWz2Nlb6lkSk/KDTxATxAT0hzv3zkMUIzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=L2xgQsxO;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D157A606A331
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 14:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D157A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=L2xgQsxO
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso484659f8f.1
        for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 06:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797517428; x=1798122228; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8FgxOUtUbPLH0XEkpZSaZh2w9GujgKzCsoXbmGv8MmI=;
        b=L2xgQsxOAYBcs49/b522pzINfA+z0P+5mOmcNV2iH1IdvOC1BuYlfX4IYua/zAn5xS
         heQx2ipezsxCoDEgNC08nOz6zWqPKB0M0mPMRaUmq245z7Er5bM58Fqa98ufpiUtfkK3
         +qt8Ggpfw0kq4WVoHMv41Y4EK3JE5FjHhOKDwnFEvI+h8hWv8NDlXc2XIN8dXphzxpS8
         VLgfXb6vvhm8g9HWIplQJzWqIL/C+FyEl1MUcTwmZ2ZW3tuEfa4wgUgCr2I0EzPXlW9i
         +95GZBEk+kT3Ie06SpX3wjGuWMP0sVU9nCU0MNzxLQ0dZIYLU5cURV36TymwT6uT3/w/
         kkuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517428; x=1798122228;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8FgxOUtUbPLH0XEkpZSaZh2w9GujgKzCsoXbmGv8MmI=;
        b=DP+7YkwDKGoo27BfrytaTMdEfdDwj+eH/UaQ6xUOdkuxtm7vvfTAsHll3PHw81JBC4
         2lRo5rfigPDKy3s+Z+nuw977DObXC+GYruSBb8DcMVEB9BRELuYLipLbY8QxAIY3cJS4
         vNEvepJxs5w3Ov21z3/9ze/NrubUsVD0sUDyeg6VvpoYvKEu4nGNpIp+7YPo9Kdacbh1
         JgC/YqWBScg7D5WoRlgaWowFqw25uKjnEz7LRlcanIaCp/8lIu8Ik7yjYa8HZBOUE3Ar
         0BkqM2hYOeXLn8NPkMct3H1AzwAOZAF6ZcbaySk5DgzDaFqCQxOEYJHbRdp09wu8TSdK
         G/eA==
X-Forwarded-Encrypted: i=1; AL+hErFqi09L9XaZDGKR5QfwObk8NN8ob2urMU1QRIoZTbTxkwJ7YSg18516t+Ax51r1tn1Gj2ZVIgU=@lists.linux.dev
X-Gm-Message-State: AB4q+uEHB9o6Bc/gmVk1MkXQILyEf5R+oUzpaN4XUn4Q8FVfcY2uiVUf
	URBxy9pu6om33VR1FfyEh4KvRIk1FBzCmouOXgkmw1ePVHf2iZnwb6+tPOcGBkgnWjs=
X-Gm-Gg: AZFdTZdjUqTn2zY4gLbwK6qWzbiYStY5cPJRXS76OTcasjXexz/JsY06DiGGYRy3yiM
	7rIaelLL1c4rsBwuHnzowPkOqFzU3dH5X5gGnc6N2mvDeyimzV8l82yf5sE2PJbUetqLfSHZKX/
	EVlxJBX+QFUcOG3O/kKxTnSHxIXkBRi8vYQJ72O6+dysa+/b39exRY9TQs1WbnjZu/P77IPvNxL
	GeWxz/727oX7mKM9JDr2bQ3A1GgsV3AoXef5U3BZI8LahZas9C7SWPeyfScx3O5vS/h8idf12uH
	YPRQr0APh48BB5NwYLgq2WLwM4d5aPyZopL9Jw2t4Gl4YNg4scJU0wBAnY9GfBpUuka9X3QEWF3
	CF69DrGcNbP8geAAJV4QS4y7RJFZB08n3eARgoQNoDk149jE8biAkqFrso/PpLFDf4jcIaabq/g
	xM0oO8YaX3+kzqQvY8rF//bvsJXqSgpweewCngcx6hArSFH2sR0ia6WR90blZb7eWZj1BWUbMYz
	LryYOq2ObDPh4716ELFD+IYgTlEIa/+3FgMCfExIbQy9VZqWE8TyTWrjaK9OEbbnNKprdKyftmd
	0x2lTs4Jb79j2dM/9OMn7nr01NrTqe+6SXwEmLNH4w==
X-Received: by 2002:a05:600c:4e86:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bd9e0bbaf9mr40469715e9.8.1797517428105;
        Thu, 17 Dec 2026 06:23:48 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm275321245e9.2.2026.12.17.06.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:23:47 -0800 (PST)
Date: Thu, 17 Dec 2026 17:23:44 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev
Subject: Re: [PATCH] KVM: arm64: Accept a full size pKVM fixblock
Message-ID: <ayPwcPSm8N-ckVLg@stanley.mountain>
References: <20261217-arm64-pkvm-fixblock-exact-pmd-rejected-v1-1-1a8976c3322f@pereq.eu>
 <ayPpBO_f140W-WF3@google.com>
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
In-Reply-To: <ayPpBO_f140W-WF3@google.com>

On Thu, Dec 17, 2026 at 01:52:04PM +0000, Vincent Donnefort wrote:
> On Thu, Dec 17, 2026 at 01:52:37PM +0300, Dan Carpenter wrote:
> > We want to accept a given block if the offset and size are less than
> > or equal to the max size.  This code only accepts for less than so
> > change the < to <=.
> 
> This commit message doesn't really explain the actual issue. The existing check
> skips a memblock whose end is PMD-aligned and whose size is less than 2 *
> PMD_SIZE.
> 
> The found memory is only temporarily mapped and the loop would just pick another
> memblock. There's no real world platform where this would entirely fail.
> 
> So for the correctness, sure... but probably without the "Fixes:" tag.

The Fixes tags apply whenever there is a mistake even when it doesn't
affect real life.  But, yeah, I left out the CC to stable because I
couldn't test it or see any evidence of users complaining about it.

regards,
dan carpenter

Ps.  I invented the Fixes tag.  :)
