Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207262;
	b=2kP65ADH6UvP/XQ010tx4mDt9F9AqFhgnmriILWPkFEy32B6JcxRmzDF+ny3V84GM+2G
	 r12LnP67j2yD+DIQg/AwuJzWOHkYtRqihPB+CMQwCOzbjQacal5xlTZmLzy4MtB3KUNU9
	 LaiZ3HLsreuMi+uU6/I7lJH5Tb+CMh7/8thHmgzT5Pr8/UqzxO57rzZDN5tn4K5lEhIZu
	 CEoZl8aBQV+NPiA0I6zERZETrv94WKRqPDjc5Jz0yZKG6M71dtvGSeKzrkhYqH5fzsMP7
	 CFyHhyVOMX9h5taGt3cG063+GYTsBiPZzt4JLdADYjtktZmGSitDCzQbsBF1ovWKq5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9zWvVWwO2lnO6+Yld0FCJKrwz48U/TWIwRZE4M+FUd4=;
	b=LJUyKdJbQD/KZIb9E6YcdTccocpw8dVoaPAHj902zW2jAq7eE9bSvfFFZAP0RlpKtRm6
	 c3A4VoW2wQBgG0lH/QL2Rs2l7UIRa7nnS+wx6f9Yvo/l/Eq9fq1rIwFrRlc574icymVDq
	 ZLBnFA15SyNW+RWiHmGIQ8JyoNuvfDvpLAliibOZhEQ46sZDRgsefoCSGXP0capwClTaI
	 pIO8cF7R6mJpZHZWWtBVs2D7nX/LFt/2fdGngVyvtwZ7Hm0znQ4xUzqwCT8Oy6nWgG4vi
	 gYnlJSyWQsWqJIHakK+iOvrP1dwRNz3NMk8HvX5UnvPmJrQkQpPkyb1KDbJ7dQsFq5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HECyXXoF;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF1A606A322
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 10:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF1A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HECyXXoF
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c515369b627so1467900066b.1
        for <kvmarm@lists.linux.dev>; Wed, 02 Dec 2026 02:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796207261; x=1796812061; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9zWvVWwO2lnO6+Yld0FCJKrwz48U/TWIwRZE4M+FUd4=;
        b=HECyXXoFNOqEfzK4lPFew5iKcNMhs7EVEG/7EW+eMTJNp7upFhsd2kgTHi7zlryYvG
         KySn+65ghpsB7l3kZccZfgePRkUn6zn0mYvgkOsvPElFgf51cFjncvR1XlRHMCyzL709
         VZ7wksfZeEOyOhhkSfgx8uUeQ78j3AcUOtT/eX/qY0MVZ7amcHIydHXR1x7YOMg0ym6d
         3uJB5h2bOcH/KDf2zvnasGP9Kjqff+LDuwA3ht/A7vPa7Q6TTTlhcChoMklkr96Mrubb
         rfuNdE9Kspn22VO5hJ6n4d+n6qHU49U+xV0oj8k5w9jkodnYh0Yai26uBww21dlPKM0C
         XOaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207261; x=1796812061;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9zWvVWwO2lnO6+Yld0FCJKrwz48U/TWIwRZE4M+FUd4=;
        b=Zf8PQgiSpoBzXX5AtS4QV1Sz2+Bv/FTkL26fDN+aqm6KFiM2LfE5MxG8qmzcBDYJbZ
         ZFx1pGfrXqQ9EN9CPxslv5cLU6KFUcpYJC+nIsd4G/Q7FXiy20OcxoT6mOK+g8EQKPNR
         qKT/Eq86FmLD767MrlpzvP92H/0tnVhPulbNEAmcEYCKii2AKzb7iGbKB7+QHwocTGzn
         UG4z4Pzt87Wun2vs7TBDYIKStE7QDttn/CM1Oo9ucN4+Kzgv1xghc7HOZqyF+8ft/Tnm
         WqBAOHEWasY0PNdQKnfko+aAFvKQUiT8yWOtQQUsqF+yg8xPUpF1WDdi6Wr+XCM39iHu
         IT5Q==
X-Forwarded-Encrypted: i=1; AL+hErESuAw2X4G7mN2tCWgxJ47/jNEqdNNwMV8pOFUwx4rb0AKubs6/Aa1bmI+nva3ZK+rKCINCakY=@lists.linux.dev
X-Gm-Message-State: APuU4Z+gHlLVqlB7RVRDf/YDmr3ZgWHvuUz/1Fcmc03aEskZ3GcVrjEZ
	AyxwjALnXnYdgWDftfZxyHBkoJ6KZIfh+sEpx8v75nyuwyLu4FSTM11L6tZQ/yLgzQ==
X-Gm-Gg: AZFdTZdNlorOOQfWOGy+cfMX/WWoMae23Hi51Xx1a3qCgSwjuOY6iGdRD0swmy7BAnI
	UQFn+aPPz/S81xRiq5Yt27gvayj3c8VlTvqSnU7pKCts6xT6pYsqGrRW6OgD4ZzmmkSy7SmJkRW
	SI1P1ewCMMx9vkSCOBciMtSph3qEuGCzvEACTF7J3pq90ghwD5r+1+ZXx41/E5iY5CKCKAmDvJG
	tlajehDhuQ4NXMLbhTltjrkfFch1FyBZDAlX6QXZI2R0BnW7jI2N6Mg1+1MSFxZRWZ3eIDTlcNg
	8kNKLnHeuB0hDXG4tKucVN4iJpAB8gEkrADPCd+gjREjk94t3f3ihW/w5VyOi1MuCPIU4vjW5qI
	RQQ49KjHoVgFUyqn86gJriB3N2UTV6FNIfb8Chg9i6LYevOlSwA+DECUuYoBWG3m/K7pDS2LGLk
	SW6NPTrb7WUDsgw5d29e9gdcE6D+RQatiTSel7Pn/9s4xViqX2bpmkD2ijROuWUA3eM1nYtrF9/
	7/EuU+BOca5FeUmZR99+kz4/TZsVFForR8uaE6cJlZJclS9Uzt6ai5Ht3zkRAkbtBKp5IuQ6ZJF
	oGv+GslzI7ruBUsT0L8gpKIIzRnG/INjADyMvOsrKFZvFUVzjQQi+M1i4BSUN0sCx2eh4wNhIL+
	Yu0YKliZ9c/KIjjEG57uj
X-Received: by 2002:a17:907:3e06:b0:c2e:2944:d6cb with SMTP id a640c23a62f3a-c513aace994mr3076101166b.13.1796207260353;
        Wed, 02 Dec 2026 02:27:40 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm15917011a12.25.2026.12.02.02.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:27:39 -0800 (PST)
Date: Wed, 2 Dec 2026 10:27:36 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com,
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com,
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com,
	qperret@google.com, weilin.chang@arm.com
Subject: Re: [PATCH v5 00/25] Huge mapping support for protected VMs
Message-ID: <aw_ymPRFNb-VTCvI@google.com>
References: <20261130155710.2371874-1-vdonnefort@google.com>
 <CA+EHjTze9eg3tArg7vPxJovjSWLrr+KCsgfee=TYRQPsCN4mrA@mail.gmail.com>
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
In-Reply-To: <CA+EHjTze9eg3tArg7vPxJovjSWLrr+KCsgfee=TYRQPsCN4mrA@mail.gmail.com>

On Mon, Nov 30, 2026 at 09:33:50PM +0000, Fuad Tabba wrote:
> Hi Vincent,
> 
> On Mon, 30 Nov 2026 15:56:44 +0000, Vincent Donnefort
> <vdonnefort@google.com> wrote:
> > Currently, pKVM handles stage-2 mappings and ownership tracking strictly
> > at the PAGE_SIZE level. This series extends pKVM to support PMD_SIZE
> > block mappings, thereby enabling Transparent Huge Pages (THP) for
> > protected guests. hugetlbfs is currently unsupported as it does not
> > appear as swapbacked.
> 
> Tested on QEMU with CONFIG_NVHE_EL2_DEBUG, protected and non-protected
> guests, including a THP-backed protected guest that gets PMD mappings,
> which are split on share.
> 
> For the series:
> Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
> 
> With the patch 1 change, for patches 1-24 (until we figure out the
> Sashiko finding):
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> 
> Cheers,
> /fuad

As always, thanks for reviewing!

-- 
Vincent
