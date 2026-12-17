Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504780;
	b=Myj+aeuToK6ktbOGQLRX90EnVlJnThDEs3ZAui/umAj8oQS0KKrJ+dZuoTDQxT8D2V//
	 ZGHnTFtJshA1128550jTCRCPt2T4WvPMfyS09D+8lY5Mv7mCqHLu/T/yjAMi139eow61c
	 pZMdWpgs3o+B836YQAusYckC65GzPasH5slxYvkx0Hivvmt9r8tN0KQN4NEJFpsK9p7Al
	 NfsBwgCu8NkthvUMXlO/+cKRH84Ln+80T7r2hNbI7P+1too1cgN0IZ2r6Nd3cUuE/bdx4
	 Qtz5bmcQu/63LQthnflQeaMiJoSSIQ3yTguT9Mdh1i81LeI0ryfpwpgyFOmrWROx0Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=hBFt9mfV16Uu6IuiPUypJctEQ8EIggGcdrOpxtQdGgI=;
	b=L9BZx97cNVsnAKzWHennr22ENxAWbIZwkdoHZ8IXIaU1l+bnl5LvhrdXN4qL93n+aN3N
	 thY2N/lIqJKZXxd005YnlKyahv9NJivnDpjLbF6VeK/fp6R6YK0tCebfOIKTn+85Gqtuc
	 1FsunUU2i2G0RGQ44Q4rMr54qkVP2w9FH03UOf9xV44zju+1WacgG3GLVUUJMXcZqYgtB
	 obzoeqzDbN14kdfH7nf/OOR2clznIs0nCSZsaJbqMcupDT5griCDXe0qovTe/pAPn81dW
	 abHb5xUCmJPPbfFWxN3XHdonA4JRvJ2c8e2p9Reb6oU+Za5zMBnns2GTEQ4h21l25Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RjKBlxMp;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528AE606A334
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 10:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528AE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RjKBlxMp
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so4516985e9.3
        for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 02:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797504779; x=1798109579; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hBFt9mfV16Uu6IuiPUypJctEQ8EIggGcdrOpxtQdGgI=;
        b=RjKBlxMpW/ybdZU5L6aVNtLSAYRy/By+L/GWbGqPHJeHAmKLpXBLN1gCMvl2XNq6im
         2TNb4pKzs4gP1R20H+pP3XBZt5iX3fMqNDWw1eQHv1stPpOOseIc6poeUVMZKMOBZxxl
         eE5Ms07c6vd924L3ElRaAmBUBBLtVTCDlB8PTZHZuD1URp4/NGx34oT5N2qXoZdlaQ0h
         tDRYHS5k0+hlCH08kf6kdTZWdrRabTPvX3GIoKf3u2JZJEl2HA/AYOwU6XxexxdHDeQw
         Eq6J7TxE1uiraLxJt4Cv9uWxJ9k41wIHSM4t+w58Yam97MjJ4i3A1TDUSdqoyS9m31mS
         e1pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504779; x=1798109579;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hBFt9mfV16Uu6IuiPUypJctEQ8EIggGcdrOpxtQdGgI=;
        b=j24HcE22MnpTA5oNAdg7jtN5ZKxB7vk91vQUJLfNbpj/K/Hw6OxKFvjoJcxc+fFzTV
         d082XUOCVul7B/CFqYscDjrjG14dD5KiXWfXyeX24Kf3CQvewiReLjol/6/pXc4aSuVn
         8neLGZMQRcqLHOg/h5H05/P9hr4NbHhcAo4vTB2kQzXGTCutSCKOei7UiJdeIm9r5WHL
         Gcw5Gi+p3QyML9xM9UFX9xH4FnFPVvqO9oSp6y0L4DEaDGqZIffg6Y0h0QQoaBjwkx2d
         ol2vnjnM5sFpVTptW8dZoHS58a7MmFBNKQEpwrhhNtT2pLfQOxNKY0P07Nte3tUBn6or
         KQQQ==
X-Forwarded-Encrypted: i=1; AL+hErGFzSn7tG0Agf91SLWBqqfYgJbcCishxankWcIxv8S2QueGrX0zeiF8BoxE476OAu82chJh7hE=@lists.linux.dev
X-Gm-Message-State: AB4q+uEr0ew2QHEDhb4frTf/msNEnCfvR/Etu9K8zu5/UFPA2x+51+9V
	ivm6+dHJGOsdZBu43eqz4k96d8p6cTdSjEQtk5vIvdzjfGhWq02JLbFhygacEeGPzos=
X-Gm-Gg: AZFdTZci6Rj1LS5bE0nMwJb1hZxm3BATMbNoRnHfPY9eaAOUcS5qb3Yi85Zh0I+zhz/
	g96LAsxMzEFucpUQ+xgA2aalDqTdz7M6UaVRajw4mGGE3OLlt43D1x9XsomTvbg29TON16eqtTk
	JK0ZEo/7euOiMI1fD0ZKoCasnbkLk3Z5w6aTIIrqTCZOl5CSzJWtT6vWo3jVhv3ZP+QUmPSLEi9
	FoXDyxiERlxzq9i8he3u9ar5xBbqbDdSBTJjkM6BAgZzrJPOXMkode5xDjwtT5Zvrw2r1lRu4RF
	4TbReCF4CBnnIMdLhEi3wlUjM71Y+FNI83iXy3tl1hEyxQywyFb/VfCJ8CK4ZaO6rp/gejSvCxK
	5hdeRCeA1/SYrjFWXjP8TpAknzpUqsfQt/GFRx904xC1mWVH93Usafe1Il6ydJiUlAtWxlBCw2i
	jtCtCQ/7Z0t1Zz+ecpXtWjCbbRz0XsoZHkqm2yJV7WqeYBFdHjsthgSCwPM+4jF53koreJ8w0Vz
	El0xJlzyubgSte88n2MinJjAXcgNbMeGNe60+F+fIA87BReRrvyr7KozNx5013W4gyI8x1JvOtg
	ZUJGEND1S0xqfoveHzaYvCltJo2HVuVF8q42fi/V1Q==
X-Received: by 2002:a05:600c:6209:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bd9e0dea24mr23731685e9.29.1797504778540;
        Thu, 17 Dec 2026 02:52:58 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm192911155e9.2.2026.12.17.02.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:52:58 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Thu, 17 Dec 2026 13:52:37 +0300
Subject: [PATCH] KVM: arm64: Accept a full size pKVM fixblock
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-arm64-pkvm-fixblock-exact-pmd-rejected-v1-1-1a8976c3322f@pereq.eu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NUQ7CIBBEr9Lst5sUMK3xKsYPWLYWK5RAbZo0v
 bugF/DzTd7M7JA5Oc5wbXZIvLrs5lBAnBqgUYcHo7OFQbayE1L0qJPvzhin1ePgNvOaaULeNC0
 YvcXET6aFLbbqQtT3pAZloIzFxEX/Ht3uP85vU+W6Xg2jM6NJOtBYoz9/aguO4wPHJtYNyAAAA
 A==
X-Change-ID: 20261217-arm64-pkvm-fixblock-exact-pmd-rejected-038cc77c3f3b
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Vincent Donnefort <vdonnefort@google.com>, 
 Quentin Perret <qperret@google.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

We want to accept a given block if the offset and size are less than
or equal to the max size.  This code only accepts for less than so
change the < to <=.

Fixes: c353fde17d8f ("KVM: arm64: np-guest CMOs with PMD_SIZE fixmap")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Note. I don't have a way to test pKVM so I haven't tested this on a
live machine, only on a simulated environment.
---
 arch/arm64/kvm/hyp/nvhe/mm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mm.c b/arch/arm64/kvm/hyp/nvhe/mm.c
index 83b74c5223c3..0833ff7e489b 100644
--- a/arch/arm64/kvm/hyp/nvhe/mm.c
+++ b/arch/arm64/kvm/hyp/nvhe/mm.c
@@ -412,7 +412,7 @@ static int create_fixblock(void)
 	/* Find a RAM phys address, PMD aligned */
 	for (i = 0; i < hyp_memblock_nr; i++) {
 		phys = ALIGN(hyp_memory[i].base, PMD_SIZE);
-		if (phys + PMD_SIZE < (hyp_memory[i].base + hyp_memory[i].size))
+		if (phys + PMD_SIZE <= (hyp_memory[i].base + hyp_memory[i].size))
 			break;
 	}
 

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261217-arm64-pkvm-fixblock-exact-pmd-rejected-038cc77c3f3b

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

